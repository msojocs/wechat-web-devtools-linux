#!/bin/bash

set -e

root_dir=$(cd "$(dirname "$0")/.." && pwd -P)
dockerfile="$root_dir/docker/Dockerfile.electron"
docker_home="$root_dir/cache/docker-home"

usage() {
    cat <<'EOF'
用法: tools/build-with-docker.sh [--platform <linux/amd64|linux/arm64>] [setup-wechat-devtools.sh 参数...]

未指定 --platform 时使用 Docker 主机架构。
在 x86_64 主机上构建 linux/arm64 需要启用 QEMU binfmt：
  docker run --privileged --rm tonistiigi/binfmt --install arm64
EOF
}

normalize_arch() {
    case "$1" in
        x86_64|amd64) echo amd64 ;;
        aarch64|arm64) echo arm64 ;;
        *) echo "$1" ;;
    esac
}

platform="${DOCKER_PLATFORM:-}"
setup_args=()
while [ $# -gt 0 ]; do
    case "$1" in
        --platform)
            if [ $# -lt 2 ]; then
                echo "错误：--platform 缺少参数" >&2
                usage >&2
                exit 1
            fi
            platform="$2"
            shift 2
            ;;
        --platform=*)
            platform="${1#*=}"
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            setup_args+=("$1")
            shift
            ;;
    esac
done

daemon_os=$(docker info --format '{{.OSType}}' 2>/dev/null || uname -s | tr '[:upper:]' '[:lower:]')
daemon_arch=$(docker info --format '{{.Architecture}}' 2>/dev/null || uname -m)
host_arch=$(normalize_arch "$daemon_arch")
host_platform="${daemon_os:-linux}/${host_arch}"

if [ -z "$platform" ]; then
    platform="$host_platform"
fi

case "$platform" in
    linux/amd64|linux/arm64)
        target_arch="${platform#linux/}"
        ;;
    *)
        echo "错误：不支持的平台 '$platform'，当前仅支持 linux/amd64 与 linux/arm64" >&2
        exit 1
        ;;
esac

if [ "$target_arch" != "$host_arch" ]; then
    echo "目标平台 $platform 与 Docker 主机架构 $host_arch 不同，检查 QEMU binfmt..."
    if ! probe_output=$(docker run --rm --platform "$platform" ubuntu:20.04 uname -m 2>&1); then
        echo "$probe_output" >&2
        echo "错误：当前 Docker 无法运行 $platform 容器。" >&2
        echo "请先启用 QEMU binfmt：docker run --privileged --rm tonistiigi/binfmt --install ${target_arch}" >&2
        echo "或在 ${target_arch} 主机上原生构建。" >&2
        exit 1
    fi
fi

image="wechat-devtools-build:electron-${target_arch}-$(sha256sum "$dockerfile" | cut -c1-12)"

mkdir -p "$docker_home"

if ! docker image inspect "$image" >/dev/null 2>&1; then
    echo "构建 Docker 镜像 $image（$platform）..."
    if docker buildx version >/dev/null 2>&1; then
        docker buildx build \
            --platform "$platform" \
            --build-arg "TARGETARCH=$target_arch" \
            -f "$dockerfile" \
            -t "$image" \
            --load \
            "$root_dir/docker"
    else
        DOCKER_BUILDKIT=1 docker build \
            --platform "$platform" \
            --build-arg "TARGETARCH=$target_arch" \
            -f "$dockerfile" \
            -t "$image" \
            "$root_dir/docker"
    fi
fi

docker run --rm -i \
    --platform "$platform" \
    -u "$(id -u):$(id -g)" \
    -e "ACTION_MODE=${ACTION_MODE:-false}" \
    -e "HOME=/workspace/cache/docker-home" \
    -e "npm_config_prefix=/workspace/cache/npm/node_global" \
    -e "npm_config_cache=/workspace/cache/npm/node_cache" \
    -e "NODEGIT_SKIP_TESTS=1" \
    -w /workspace \
    -v "$root_dir:/workspace" \
    "$image" \
    bash ./tools/setup-wechat-devtools.sh "${setup_args[@]}"
