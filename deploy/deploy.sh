#!/usr/bin/env bash
# Deploy of Project Zomboid. Usage (from platform): CONFIRM=si /srv/platform/scripts/deploy.sh zomboid main [branch]
# Pull -> seed config (first time only) -> compose up. Recreating kicks players.
set -euo pipefail
BRANCH="${1:-main}"
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(dirname "$HERE")"
cd "$HERE"

[ -f "$REPO/.env" ] || { echo "missing $REPO/.env (cp .env.example .env and fill it)" >&2; exit 1; }

git -C "$REPO" fetch --depth 1 origin "$BRANCH"
OLD=$(git -C "$REPO" rev-parse --short HEAD)
git -C "$REPO" checkout -q -B "$BRANCH" "origin/$BRANCH"
echo "deploy: $OLD -> $(git -C "$REPO" rev-parse --short HEAD) ($BRANCH)"

# The server rewrites its config at runtime, so the repo copy only seeds missing files.
D=/srv/data/zomboid
mkdir -p "$D/server/Server" "$D/workshop" "$D/game"
for f in "$REPO"/config/*; do
  [ -e "$D/server/Server/$(basename "$f")" ] || cp "$f" "$D/server/Server/"
done

docker compose --env-file ../.env pull
docker compose --env-file ../.env up -d
docker image prune -f >/dev/null
echo "up. first start downloads the mods: docker logs -f pz-server"
