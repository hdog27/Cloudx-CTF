import json, pathlib, re, subprocess, tempfile, unittest
ROOT=pathlib.Path(__file__).resolve().parents[1]
SCRIPT=(ROOT/"install-coach.sh").read_text()
SOURCE=SCRIPT.split("<<'LOCAL_CHECK'\n",1)[1].split("\nLOCAL_CHECK",1)[0]
ns={"__name__":"test_module"}
exec(compile(SOURCE,"local-check","exec"),ns)
class CoachTests(unittest.TestCase):
    def test_installer_syntax_and_python(self):
        subprocess.run(["bash","-n",str(ROOT/"install-coach.sh")],check=True)
        for tag in ("COACH","AUTO","QUIZ","LOCAL_CHECK"):
            code=SCRIPT.split("<<'"+tag+"'\n",1)[1].split("\n"+tag,1)[0]
            compile(code,tag,"exec")
    def test_flags_match_manifest(self):
        flags=dict(line.split() for line in SCRIPT.split("<<'FLAGS'\n",1)[1].split("\nFLAGS",1)[0].splitlines())
        manifest=json.loads((ROOT.parent/"frontend/ctfd/completion-flags.json").read_text())
        self.assertEqual(flags,{x["challenge"]:x["flag"] for x in manifest})
        self.assertEqual(len(flags),25)
        self.assertEqual(len(set(flags.values())),25)
    def test_log_exercise(self):
        with tempfile.TemporaryDirectory() as tmp:
            p=pathlib.Path(tmp)/"cloudx-practice-07";p.mkdir()
            (p/"count.txt").write_text("3\n")
            (p/"failures.txt").write_text("09:01 login failure demo\n09:02 login failure demo\n09:04 login failure demo\n")
            self.assertTrue(ns["check"]("07",pathlib.Path(tmp)))
            (p/"count.txt").write_text("2")
            self.assertFalse(ns["check"]("07",pathlib.Path(tmp)))
    def test_config_exercise(self):
        with tempfile.TemporaryDirectory() as tmp:
            p=pathlib.Path(tmp)/"cloudx-practice-21";p.mkdir()
            f=p/"sshd_config";f.write_text("PermitRootLogin no\nPasswordAuthentication no\n");f.chmod(0o600)
            self.assertTrue(ns["check"]("21",pathlib.Path(tmp)))
            f.chmod(0o644)
            self.assertFalse(ns["check"]("21",pathlib.Path(tmp)))

    def test_automatic_context_and_manual_override(self):
        hook=SCRIPT.split("<<'BASH_COACH'\n",1)[1].split("\nBASH_COACH",1)[0]
        subprocess.run(["bash","-n"],input=hook,text=True,check=True)
        # Exercise the actual classifier without invoking the installed coach.
        classifier=hook.split("  cloudx_detect() {\n",1)[1].split("\n  cloudx_coach_prompt()",1)[0]
        code="cloudx_detect() {\n"+classifier+"\nCLOUDX_AUTO=1\nCLOUDX_CHALLENGE=01\ncloudx_detect 'mkdir -p ~/cloudx-practice-21'\n[[ $CLOUDX_CHALLENGE == 21 ]] || exit 1\ncloudx_detect 'grep DENIED /opt/cloudx/fixtures/23/events.log'\n[[ $CLOUDX_CHALLENGE == 23 ]] || exit 2\nCLOUDX_AUTO=0\ncloudx_detect 'cd ~/cloudx-practice-25'\n[[ $CLOUDX_CHALLENGE == 23 ]] || exit 3\nCLOUDX_AUTO=1\ncloudx_detect 'ls -l ~/legacy-backups/'\n[[ $CLOUDX_CHALLENGE == 01 ]] || exit 4\n"
        subprocess.run(["bash","-c",code],check=True)
