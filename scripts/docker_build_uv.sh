#!/usr/bin/env bash
# Build Docker image with uv/uvx added on top of official image.
# Run from repo root: bash scripts/docker_build_uv.sh [IMAGE_TAG] [EXTRA_ARGS...]
# Example: bash scripts/docker_build_uv.sh agentscope/copaw:uv
set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

DOCKERFILE="${DOCKERFILE:-$REPO_ROOT/Dockerfile.uv}"
TAG="${1:-agentscope/copaw:uv}"
shift || true

echo "[docker_build_uv] Building image: $TAG (Dockerfile: $DOCKERFILE)"
docker build -f "$DOCKERFILE" -t "$TAG" "$@" .
echo "[docker_build_uv] Done."
