#!/usr/bin/env python3
"""Run inside the CTFd app container: python < install_analytics.py."""
from datetime import datetime, timezone
from pathlib import Path
import re
from CTFd import create_app
from CTFd.utils import get_config, set_config

BEGIN = "<!-- hmax Rybbit analytics -->"
END = "<!-- /hmax Rybbit analytics -->"
SNIPPET = """<!-- hmax Rybbit analytics -->
<script src="https://analytics.hmax.space/api/script.js?siteId=186fedb040ef" defer data-skip-patterns='["/admin","/admin/**","/login","/register","/reset_password","/reset_password/**","/confirm","/confirm/**","/settings","/settings/**"]'></script>
<!-- /hmax Rybbit analytics -->"""
app = create_app()
with app.app_context():
    previous = get_config("theme_header") or ""
    if BEGIN in previous:
        updated = re.sub(re.escape(BEGIN) + r".*?" + re.escape(END), lambda _: SNIPPET, previous, flags=re.S)
    else:
        updated = previous + ("\n" if previous else "") + SNIPPET
    if updated != previous:
        backup = Path("/var/log/CTFd") / ("theme-header-before-rybbit-" + datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ") + ".html")
        backup.write_text(previous)
        backup.chmod(0o600)
        set_config("theme_header", updated)
        print("Rybbit installed; previous theme header backed up:", backup)
    else:
        print("Rybbit already installed; no changes")
