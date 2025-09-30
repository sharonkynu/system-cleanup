#!/bin/bash
# Docker cleanup script to free up space
# Use with caution: this will remove unused containers, images, volumes, and build cache.

echo "=== Cleaning up dangling images ==="
docker rmi $(docker images --filter "dangling=true" -q --no-trunc) 2>/dev/null || true

echo "=== Cleaning up buildx cache ==="
docker buildx prune -f

echo "=== Removing unused containers ==="
docker container prune -f

echo "=== Removing unused images ==="
docker image prune -a -f

echo "=== Removing unused volumes ==="
docker volume prune -f

echo "=== Removing unused builder cache ==="
docker builder prune -a -f

echo "=== Running system prune (final cleanup) ==="
docker system prune -a --volumes -f

echo "=== Docker cleanup complete ==="

