# Project Zomboid · p3rcha (Build 42)

Project repo for the `/srv` platform. Follows the `deploy/` contract.

```
deploy/compose.yaml   # server + mod list (WORKSHOP_IDS / MOD_IDS)
deploy/deploy.sh      # pull + seed config + up
config/               # initial server ini and sandbox vars
.env                  # passwords, only on the server
/srv/data/zomboid/    # game install, saves, live config, logs, downloaded mods
```

- Deploy: `CONFIRM=si /srv/platform/scripts/deploy.sh zomboid main`
- Logs: `docker logs -f pz-server`
- Console: `docker attach pz-server` (detach with Ctrl-p Ctrl-q)
- Join: `<server ip>:16261`
- `config/` only seeds missing files. To change sandbox or ini settings later, edit
  `/srv/data/zomboid/server/Server/` with the server stopped.
- Mods: edit `deploy/compose.yaml`, push, deploy.
