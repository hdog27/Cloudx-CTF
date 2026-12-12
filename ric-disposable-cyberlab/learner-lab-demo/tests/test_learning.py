"""Exercise the actual embedded release on an unprivileged host without AWS."""
import ast
import contextlib
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tarfile
import tempfile
import types
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
INSTALL = (ROOT / "install-coach.sh").read_text()
YAML = (ROOT / "cloudx-demo.yaml").read_text()

def block(tag):
    return INSTALL.split("<<'" + tag + "'\n", 1)[1].split("\n" + tag, 1)[0]

def module(tag, **paths):
    code = block(tag).replace('sys.path.insert(0, "/opt/cloudx")', '')
    for name, value in paths.items():
        code = code.replace(name, str(value))
    m = types.ModuleType(tag)
    exec(compile(code, tag, "exec"), vars(m))
    return m

class RuntimeTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.home = Path(tmp.name)
        topics = self.home / "topics"
        topics.write_text(block("TOPICS"))
        self.lib = module("LEARNING", **{"/opt/cloudx/topics.txt": topics})
        self.lib.WORK = self.home / ".cloudx"
        self.lib.PROGRESS = self.home
        mods = patch.dict(sys.modules, learning=self.lib)
        mods.start()
        self.addCleanup(mods.stop)
        self.auto = module("AUTO")
        self.coach = module("COACH")
        self.local = module("LOCAL_CHECK")
        self.local.FIX = self.home / "fixtures"

    def workspace(self, n):
        p = self.home / ("cloudx-practice-" + n)
        p.mkdir()
        return p

    def test_artifact(self):
        self.assertIn(hashlib.sha256(INSTALL.encode()).hexdigest(), YAML)
        self.assertRegex(YAML, r"Cloudx-CTF/[0-9a-f]{40}/ric-disposable-cyberlab/learner-lab-demo/install-coach.sh")
        self.assertIn("sha256sum --check -", YAML)
        self.assertIn("DependsOn: [DefaultRoute, RouteAssociation]", YAML)
        self.assertIn("--stack-name $" + "{AWS::StackName}", YAML)
        self.assertIn("AccuracySec=1s", block("TIMER"))
        subprocess.run(["bash", "-n"], input=block("PREFLIGHT"), text=True, check=True)
        for tag in ("AUTO", "QUIZ", "COACH", "LEARNING", "LOCAL_CHECK"):
            ast.parse(block(tag), feature_version=(3, 9))

    def test_track_coverage_and_flag_routes(self):
        ids = [n for _, track in self.lib.TRACKS.values() for n in track.split()]
        self.assertEqual(sorted(ids), [f"{i:02d}" for i in range(1,26)])
        self.assertEqual(set(ids), set(self.lib.TOPICS))
        self.assertEqual(len(self.lib.LOCAL), 11)
        self.assertEqual(len(self.lib.QUIZZES), 13)
        expected = dict(line.split() for line in block("FLAGS").splitlines())
        data = {node.targets[0].id: ast.literal_eval(node.value) for node in ast.parse(block("QUIZ")).body
                if isinstance(node, ast.Assign) and isinstance(node.value, ast.Dict)}
        self.assertEqual(set(data["questions"]), set(self.lib.QUIZZES))
        self.assertEqual(data["flags"], {n: expected[n] for n in self.lib.QUIZZES})
        self.assertIn(expected["03"], (ROOT / "aws_grade.py").read_text())

    def test_quiz_and_scope(self):
        def take(answer, n):
            with patch.object(sys, "argv", ["cloudx-check", n]), patch("random.shuffle"), \
                 patch("builtins.input", return_value=answer), contextlib.redirect_stdout(io.StringIO()) as out:
                module("QUIZ")
                return out.getvalue()
        with self.assertRaises(SystemExit):
            take("0", "09")
        with self.assertRaises(SystemExit):
            take("1", "21")
        self.assertFalse(self.lib.summary()["events"])
        with self.assertRaises(SystemExit):
            take("2", "09")
        self.assertNotIn("09", self.lib.summary()["knowledge"])
        self.assertIn("CLOUDX{", take("1", "09"))
        r = self.lib.summary()
        self.assertEqual(r["knowledge"], ["09"])
        self.assertEqual(self.lib.history(r, "09", "quiz"), [False, True])
        self.assertNotIn("CLOUDX{", json.dumps(r))
        self.assertEqual((self.lib.WORK / "practice.json").stat().st_mode & 0o777, 0o600)

    def test_snapshot_is_not_an_attempt(self):
        state = {}
        for score in (20, 20, 85, 85, 100, 100):
            state = self.auto.observe(state, {"01": score, "04": 0}, "stamp")
        self.assertEqual([e["score"] for e in state["changes"]], [20, 85, 100])
        (self.home / "observations.json").write_text(json.dumps(state))
        self.assertEqual(self.lib.summary()["current_local"], ["01"])
        self.assertFalse(self.lib.summary()["events"])

    def test_personal_bookmark_cannot_award_flags(self):
        code = self.lib.bookmark(["04", "09", "21"])
        with contextlib.redirect_stdout(io.StringIO()):
            self.lib.resume(code)
        r = self.lib.summary()
        self.assertEqual(r["prior"], ["04", "09", "21"])
        self.assertFalse(self.lib.completed(r))
        self.assertFalse((self.home / "latest.txt").exists())
        for bad in (code + "0", self.lib.bookmark(["03"]), "anything"):
            with self.assertRaises(SystemExit):
                self.lib.resume(bad)

    def test_incident_is_unscored(self):
        with patch("builtins.input", side_effect=["1", "1", "3"]), contextlib.redirect_stdout(io.StringIO()):
            self.coach.incident()
        r = self.lib.summary()
        self.assertFalse(self.lib.completed(r))
        self.assertEqual(self.lib.history(r, "20", "case"), [False])
        self.assertFalse(self.lib.history(r, "20", "quiz"))

    def test_directory_and_mode_checks(self):
        for n, directory, files in (("04",0o700,{"notes.txt":0o600}),
                                    ("08",0o755,{"public.txt":0o644,"private.txt":0o600})):
            p = self.workspace(n)
            p.chmod(directory)
            for name, mode in files.items():
                (p/name).write_text("practice")
                (p/name).chmod(mode)
            self.assertTrue(self.local.check(n, self.home))
            (p/name).chmod(0o666)
            self.assertFalse(self.local.check(n, self.home))

    def test_checksums_and_restore(self):
        digest = hashlib.sha256(b"before").hexdigest()
        p = self.workspace("05")
        (p/"document.txt").write_text("before")
        (p/"checksums.txt").write_text(digest+"  ./document.txt\n")
        self.assertFalse(self.local.check("05", self.home))
        (p/"document.txt").write_text("after")
        self.assertTrue(self.local.check("05", self.home))
        p = self.workspace("06")
        (p/"app.conf").write_text("after")
        (p/"app.conf.bak").write_text("before")
        (p/"app.conf.bak").chmod(0o600)
        (p/"original.sha256").write_text(digest+"  app.conf\n")
        self.assertFalse(self.local.check("06", self.home))
        (p/"app.conf").write_text("before")
        self.assertTrue(self.local.check("06", self.home))

    def test_artifacts_and_alternative_format(self):
        (self.local.FIX/"23").mkdir(parents=True)
        (self.local.FIX/"23/events.log").write_text("1 DENIED x\n2 ALLOWED y\n3 DENIED z\n")
        for n, name, answer in [
            ("21", "sshd_config", "PasswordAuthentication    no\n# note\npermitrootlogin no\n"),
            ("22", "inventory.txt", "service.conf\napp.conf\n"),
            ("23", "denied.log", "1 DENIED x\n3 DENIED z\n"),
            ("24", "changed.txt", "settings.conf\n")]:
            f = self.workspace(n)/name
            f.write_text(answer)
            f.chmod(0o600)
            self.assertTrue(self.local.check(n, self.home), n)
            f.write_text(answer + "extra")
            self.assertFalse(self.local.check(n, self.home), n)

    def test_archive_structure(self):
        src = self.local.FIX/"25"
        src.mkdir(parents=True)
        a = self.workspace("25")/"evidence.tar.gz"
        for prefix in ("", "./", "sub/"):
            with tarfile.open(a, "w:gz") as archive:
                for name in ("events.log", "report.txt"):
                    (src/name).write_text("sample " + name)
                    archive.add(src/name, arcname=prefix+name)
            a.chmod(0o600)
            self.assertEqual(self.local.check("25", self.home), prefix != "sub/")
        a.write_text("invalid")
        self.assertFalse(self.local.check("25", self.home))

    def test_shell_manual_auto_and_exit_feedback(self):
        # Use the real Bash prompt hook with deterministic stand-ins for console output.
        rc = self.home / "rc"
        rc.write_text("cloudx-coach() { echo advice-$CLOUDX_CHALLENGE; }\ncloudx-welcome() { :; }\n" + block("BASH_COACH"))
        result = subprocess.run(["bash", "--noprofile", "--rcfile", str(rc), "-i"],
            input="mkdir cloudx-practice-21\ncloudx-start 04\ncd cloudx-practice-21\ncloudx-start auto\ngrep missing /dev/null\necho result-$?\ncloudx-mode advanced\ncloudx-start 07\nexit 0\n",
            cwd=self.home, env={"HOME":str(self.home),"PATH":os.environ["PATH"], "TERM":"dumb"},
            capture_output=True, text=True, timeout=10, check=True)
        self.assertEqual(re.findall(r"advice-(\d+)",result.stdout)[:4], ["01","21","04","21"])
        self.assertIn("grep found no match",result.stdout)
        self.assertIn("result-1",result.stdout)
        self.assertIn("advice-07",result.stdout)
