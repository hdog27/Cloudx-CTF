# Frontend

For the MVP, prefer using CTFd rather than building a custom CTF website from scratch.

Only add custom frontend work if it directly supports lab launch/status and the core prototype is already working.

## Self-hosted visit analytics

The CTFd frontend uses Rybbit to track page visits alongside the portfolio and SOC lab. Browsers send pageviews directly to the public analytics collector; visitors stay on the CTF website.

Set `CTFD_CONTAINER` to the running CTFd application container name, then run:

```sh
docker exec -i "$CTFD_CONTAINER" python < ric-disposable-cyberlab/frontend/ctfd/install_analytics.py
```

This updates CTFd's supported `theme_header` setting, preserves existing header content, and saves a backup in CTFd's log directory. It is safe to run again and does not edit upstream templates.

Tracking skips admin, login, registration, password reset, confirmation, and account settings paths. In Rybbit, enable First-Party Proxy when using a trusted reverse proxy, disable URL Parameters, and leave session replay and form capture off. The snippet's site ID is a public identifier, not a credential.

To remove tracking, delete only the block between the `hmax Rybbit analytics` comments in CTFd's theme header, preserving other custom HTML.

## Guided challenge pilot

See [guided pilot setup](ctfd/GUIDED-PILOT.md) for CTFd challenge seeding and the optional local instructor lab console.
