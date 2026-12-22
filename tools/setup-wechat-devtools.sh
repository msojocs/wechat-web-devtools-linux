#!/bin/bash
#
# 指定版本：
# 格式：version=xxxx
# version: latest - 最新
#          x.xx.xxxxx - 指定版本号
# 

root_dir=$(cd `dirname $0`/.. && pwd -P)

export PATH="$root_dir/tools:$PATH"

success() {
    echo -e "\033[42;37m 成功 \033[0m $1"
}
fail() {
    echo -e "\033[41;37m 失败 \033[0m $1"
}
notice() {
    echo -e "\033[36m $1 \033[0m "
}

source "$root_dir/tools/error-handler.sh"
DEVTOOLS_SUPPRESS_CHILD_SCRIPT_ERROR=true
devtools_enable_error_trap # 捕获错误情况
set -ex

# 使用构建环境提供的 Node.js，npm 构建工具安装到项目缓存。
for command in node npm npx; do
  if ! command -v "$command" >/dev/null 2>&1; then
    fail "缺少构建依赖 $command，请安装 Node.js（推荐 22 LTS，含 npm/npx）或使用 tools/build-with-docker.sh"
    exit 1
  fi
done
export npm_config_prefix="${npm_config_prefix:-$root_dir/cache/npm/node_global}"
export npm_config_cache="${npm_config_cache:-$root_dir/cache/npm/node_cache}"
export PATH="$npm_config_prefix/bin:$PATH"
notice "使用环境 Node.js: $(command -v node)"
node --version
npm --version

mkdir -p "$root_dir/tmp"
# 步骤
source "step.sh"

if [ $CURRENT_STEP == $INSTALL_START ];then
  rm -rf "$root_dir"/{electron,resources}
  step_switch $INSTALL_NPM_CONFIG_SUCCESS
fi

if [[ -z "$HOME" || "$HOME" = "/" ]]; then
  # 部分环境HOME定义异常，导致权限问题
  export HOME="/tmp/home"
  mkdir -p /tmp/home
fi

if [ $CURRENT_STEP == $INSTALL_NPM_CONFIG_SUCCESS ];then
  notice "=====安装node-gyp asar===="
  npm uninstall node-gyp -g
  npm install node-gyp@11 asar -g --registry=http://registry.npmmirror.com/
  echo $PATH
  node-gyp install
  node-gyp list
  step_switch $INSTALL_GYP_SUCCESS
fi

if [ $CURRENT_STEP == $INSTALL_GYP_SUCCESS ];then
  echo "==========Initializing electron=========="
  if [ -f "$root_dir/electron/electron" ]; then
    success "electron安装完毕"
  else
    "$root_dir/tools/update-electron.sh" $@
  fi
  step_switch $INSTALL_ELECTRON_SUCCESS
fi

# 7z旧版本解压不正常
# rm -rf "$root_dir/tmp/7z"
# mkdir -p "$root_dir/tmp/7z"
# cd "$root_dir/tmp/7z"
# wget https://www.7-zip.org/a/7z2107-linux-x64.tar.xz
# tar -xJf 7z2107-linux-x64.tar.xz
# ln -s 7zz 7z
# export PATH="$root_dir/tmp/7z:$PATH"

if [ $CURRENT_STEP == $INSTALL_ELECTRON_SUCCESS ];then
  notice "==========Initializing wechat-devtools package=========="
  if [[ $@ == *version* ]];then
    # 参数有版本号，优先级高，清空TARGET_VERSION
    echo "参数有版本号"
    TARGET_VERSION=""
  else
    # 参数没有版本号，获取
    echo "参数没有版本号"
    VERSION_DATA=$(node "$root_dir/tools/parse-config.js" --get-devtools-version $@)
    TARGET_VERSION="$VERSION_DATA"
  fi
  echo "TARGET_VERSION: $TARGET_VERSION"
  if [ ! -f "$root_dir/resources/app/package.json" ];then
    # 没装，直接装
    "$root_dir/tools/update-wechat-devtools.sh" $@
    
    step_switch $INSTALL_WECHAT_SUCCESS
  else
    # 装了，获取已安装版本
    DEVTOOLS_VERSION=$(node -p \
      "JSON.parse(require('fs').readFileSync(process.argv[1], 'utf8')).version" \
      "$root_dir/resources/app/package.json")
    # 已安装, 比较目标版本
    if [ "$TARGET_VERSION" != "$DEVTOOLS_VERSION" ];then
      "$root_dir/tools/update-wechat-devtools.sh" $@
    fi
    step_switch $INSTALL_WECHAT_SUCCESS
  fi
fi

if [ $CURRENT_STEP == $INSTALL_WECHAT_SUCCESS ];then
  notice "Patching wechat-devtools editor selection autocopy"
  "$root_dir/tools/fix-selection-copy-node.js"
  step_switch $INSTALL_FIX_SUCCESS
fi
if [ $CURRENT_STEP == $INSTALL_FIX_SUCCESS ];then
  notice "Rebuilding wechat-devtools node modules"
  "$root_dir/tools/rebuild-node-modules.sh" $@
  step_switch $INSTALL_REBUILD_SUCCESS
fi

if [ $CURRENT_STEP == $INSTALL_REBUILD_SUCCESS ];then
  notice "Patching package name"
  "$root_dir/tools/fix-package-name.js"

  notice "Patching CLI supports"
  "$root_dir/tools/fix-cli.sh"

  notice "Patching skill supports"
  "$root_dir/tools/fix-skill.sh"

  notice "Patching compiler supports"
  "$root_dir/tools/fix-compiler.sh"

  notice "Patching data path"
  "$root_dir/tools/fix-data-path.sh"

  notice "Patching lazyImport compatibility"
  "$root_dir/tools/fix-lazy-import.sh"

  notice "Patching Other"
  "$root_dir/tools/fix-other.sh" $@

  notice "Patch Skyline"
  "$root_dir/tools/patch-skyline.sh"
fi

success "微信开发者工具安装完毕"

step_over
