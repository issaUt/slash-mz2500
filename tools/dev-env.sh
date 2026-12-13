# Source this file: source ~/work/slash/tools/dev-env.sh
if [[ -z "${BASH_VERSION:-}" ]]; then
  echo 'Use bash to source tools/dev-env.sh.' >&2
  return 1
fi
_slash_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
_slash_config="${SLASH_TOOLCHAIN_CONFIG:-$_slash_root/build-config/toolchain.local.env}"
if [[ ! -f "$_slash_config" ]]; then
  echo 'Create build-config/toolchain.local.env from toolchain.env.example first.' >&2
  unset _slash_root _slash_config
  return 1
fi
source "$_slash_config"
export SLASH_COMPILER DOTNET_ROOT SLANG_BUILD_CACHE
export SLANG_HOME="$SLASH_COMPILER"
export SLANGC="$SLASH_COMPILER/bin/slangc"
export SLANGBUILD="$SLASH_COMPILER/bin/slangbuild"
export AILZ80ASM="$SLASH_COMPILER/bin/AILZ80ASM"
export PATH="$SLASH_COMPILER/bin:$DOTNET_ROOT:$PATH"
export DOTNET_CLI_HOME="$SLANG_BUILD_CACHE/dotnet-home"
export NUGET_PACKAGES="$SLANG_BUILD_CACHE/nuget"
export TMPDIR="$SLANG_BUILD_CACHE/tmp"
export DOTNET_BUNDLE_EXTRACT_BASE_DIR="$SLANG_BUILD_CACHE/dotnet-bundles"
export DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_NOLOGO=1
mkdir -p "$DOTNET_CLI_HOME" "$NUGET_PACKAGES" "$TMPDIR" "$DOTNET_BUNDLE_EXTRACT_BASE_DIR"
unset _slash_root _slash_config
