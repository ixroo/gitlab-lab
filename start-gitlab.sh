#!/usr/bin/env bash
set -uo pipefail
timeout 90 bash -c 'until docker info >/dev/null 2>&1; do sleep 2; done' || true
EXT="https://${CODESPACE_NAME}-8929.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}"
docker rm -f gitlab >/dev/null 2>&1 || true
docker run -d --name gitlab -p 8929:8929 \
  -e GITLAB_ROOT_PASSWORD='AegisGitLab2026!' \
  -e GITLAB_OMNIBUS_CONFIG="external_url '${EXT}'
nginx['listen_port']=8929
nginx['listen_https']=false
puma['worker_processes']=1
sidekiq['concurrency']=5
prometheus_monitoring['enable']=false" \
  gitlab/gitlab-ce:latest
echo "GitLab starting at ${EXT}"
