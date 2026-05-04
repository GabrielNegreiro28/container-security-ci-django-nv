#!/usr/bin/env sh
set -eu

docker stop django-app 2>/dev/null || true
docker rm django-app 2>/dev/null || true
docker rm zap-scan 2>/dev/null || true
docker rm django-inspec 2>/dev/null || true
docker network rm zap-net 2>/dev/null || true
docker volume rm zap-vol 2>/dev/null || true

echo "Docker lab resources cleaned up."
