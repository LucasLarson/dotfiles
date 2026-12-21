#!/usr/bin/env zsh

## Powerlevel10k
# shellcheck disable=SC1090
. "${XDG_CACHE_HOME:-${HOME%/}/.cache}"'/p10k-instant-prompt-'"${LOGNAME:-${USER:-${USERNAME-}}}"'.zsh' 2>/dev/null
# shellcheck disable=SC1094
. "${DOTFILES-}"'/custom/themes/powerlevel10k/powerlevel10k.zsh-theme' 2>/dev/null

## PATH
PATH="$(command -p -- getconf -- PATH)${PATH:+:${PATH-}}"
test -d '/usr/local/sbin' &&
  PATH='/usr/local/sbin'"${PATH:+:${PATH-}}"
test -d '/usr/local/bin' &&
  PATH='/usr/local/bin'"${PATH:+:${PATH-}}"
test -d "${HOME%/}"'/bin' &&
  PATH="${HOME%/}"'/bin'"${PATH:+:${PATH-}}"
test -d "${HOME%/}"'/.local/bin' &&
  PATH="${HOME%/}"'/.local/bin'"${PATH:+:${PATH-}}"
test -d "${DOTFILES-}"'/bin' &&
  PATH="${DOTFILES-}"'/bin'"${PATH:+:${PATH-}}"

## History
HISTFILE="${HOME%/}"'/.'"$(basename -- "${SHELL%%[0-9-]*}")"'_history' &&
  export HISTFILE
SAVEHIST="$(getconf -- UINT_MAX)" &&
  export SAVEHIST &&
  HISTSIZE="${SAVEHIST-}" &&
  export HISTSIZE

## Plugins
PLUGINS='gunstage:git-default-branch:zsh-abbr:zsh-diff-so-fancy:zsh-autosuggestions'"${PLUGINS:+:${PLUGINS-}}"

# plugin: fast-syntax-highlighting
PLUGINS='fast-syntax-highlighting'"${PLUGINS:+:${PLUGINS-}}"

# plugin: zsh-history-substring-search
PLUGINS='zsh-history-substring-search'"${PLUGINS:+:${PLUGINS-}}" && {
  bindkey '^[OA' history-substring-search-up
  bindkey '^[OB' history-substring-search-down
}
export PLUGINS

## Keyboard shortcuts
bindkey '^?' backward-delete-char
bindkey '^A' beginning-of-line
bindkey '^[[3~' delete-char
bindkey '^E' end-of-line
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^[[Z' reverse-menu-complete

## Plugins and custom scripts
# shellcheck disable=SC1090
test -d "${custom-}" && {
  for file in "${custom-}"/plugins/**/*.plugin.*sh; do
    . "${file-}" 2>/dev/null &&
      FPATH="${FPATH:+${FPATH-}:}${file%/*}"
  done
  for file in "${custom-}"/*sh; do
    test -s "${file-}" &&
      test ! -L "${file-}" &&
      . "${file-}"
  done
}

## MANPATH
test -d '/usr/local/man' &&
  MANPATH='/usr/local/man'"${MANPATH:+:${MANPATH-}}"
test -d '/usr/share/man' &&
  MANPATH='/usr/share/man'"${MANPATH:+:${MANPATH-}}"
command man -w >/dev/null 2>&1 &&
  MANPATH="${MANPATH:+${MANPATH-}:}$(command man -w)"

## EDITOR
EDITOR="$(
  command -v -- nvim ||
    command -v -- vim ||
    command -v -- vi
)" &&
  export EDITOR &&
  alias e='"${EDITOR:-vi}"' &&
  VISUAL="${VISUAL:-${EDITOR:-vi}}" &&
  export VISUAL

## Homebrew
if command -v -- brew >/dev/null 2>&1; then
  HOMEBREW_PREFIX="$(command brew --prefix)"
  test -d "${HOMEBREW_PREFIX-}"'/sbin' &&
    PATH="${HOMEBREW_PREFIX-}"'/sbin'"${PATH:+:${PATH-}}"

  # GNU bc
  test -d "${HOMEBREW_PREFIX-}"'/opt/bc/bin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/bc/bin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/bc/share/man' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/bc/share/man'"${MANPATH:+:${MANPATH-}}"

  # uutils coreutils
  test -d "${HOMEBREW_PREFIX-}"'/opt/uutils-coreutils/libexec/uubin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/uutils-coreutils/libexec/uubin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/uutils-coreutils/libexec/uuman' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/uutils-coreutils/libexec/uuman'"${MANPATH:+:${MANPATH-}}"

  # curl
  test -d "${HOMEBREW_PREFIX-}"'/opt/curl/bin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/curl/bin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/curl/share/man' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/curl/share/man'"${MANPATH:+:${MANPATH-}}"

  # file
  test -d "${HOMEBREW_PREFIX-}"'/opt/file/bin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/file/bin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/file/share/man' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/file/share/man'"${MANPATH:+:${MANPATH-}}"

  # GNU findutils
  test -d "${HOMEBREW_PREFIX-}"'/opt/findutils/libexec/gnubin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/findutils/libexec/gnubin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/findutils/libexec/gnuman' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/findutils/libexec/gnuman'"${MANPATH:+:${MANPATH-}}"

  # GNU grep
  test -d "${HOMEBREW_PREFIX-}"'/opt/grep/libexec/gnubin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/grep/libexec/gnubin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/grep/libexec/gnuman' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/grep/libexec/gnuman'"${MANPATH:+:${MANPATH-}}"

  # libarchive
  test -d "${HOMEBREW_PREFIX-}"'/opt/libarchive/bin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/libarchive/bin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/libarchive/share/man' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/libarchive/share/man'"${MANPATH:+:${MANPATH-}}"

  # GNU make
  test -d "${HOMEBREW_PREFIX-}"'/opt/make/libexec/gnubin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/make/libexec/gnubin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/make/libexec/gnuman' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/make/libexec/gnuman'"${MANPATH:+:${MANPATH-}}"

  # openssl
  test -d "${HOMEBREW_PREFIX-}"'/opt/openssl/bin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/openssl/bin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/openssl/share/man' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/openssl/share/man'"${MANPATH:+:${MANPATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/openssl/lib' &&
    LDFLAGS="${LDFLAGS:+${LDFLAGS-} }"'-L'"${HOMEBREW_PREFIX-}"'/opt/openssl/lib' &&
    export LDFLAGS
  test -d "${HOMEBREW_PREFIX-}"'/opt/openssl/include' &&
    CPPFLAGS="${CPPFLAGS:+${CPPFLAGS-} }"'-I'"${HOMEBREW_PREFIX-}"'/opt/openssl/include' &&
    export CPPFLAGS
  test -d "${HOMEBREW_PREFIX-}"'/opt/openssl/lib/pkgconfig' &&
    PKG_CONFIG_PATH="${PKG_CONFIG_PATH:+${PKG_CONFIG_PATH-}:}${HOMEBREW_PREFIX-}"'/opt/openssl/lib/pkgconfig' &&
    export PKG_CONFIG_PATH

  # GNU sed
  test -d "${HOMEBREW_PREFIX-}"'/opt/gnu-sed/libexec/gnubin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/gnu-sed/libexec/gnubin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/gnu-sed/libexec/gnuman' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/gnu-sed/libexec/gnuman'"${MANPATH:+:${MANPATH-}}"

  # GNU tar
  # otherwise `tar` requires `tar --no-mac-metadata`
  test -d "${HOMEBREW_PREFIX-}"'/opt/gnu-tar/libexec/gnubin' &&
    PATH="${HOMEBREW_PREFIX-}"'/opt/gnu-tar/libexec/gnubin'"${PATH:+:${PATH-}}"
  test -d "${HOMEBREW_PREFIX-}"'/opt/gnu-tar/libexec/gnuman' &&
    MANPATH="${HOMEBREW_PREFIX-}"'/opt/gnu-tar/libexec/gnuman'"${MANPATH:+:${MANPATH-}}"
fi

## Rust
test -d "${HOME%/}"'/.cargo/bin' &&
  PATH="${HOME%/}"'/.cargo/bin'"${PATH:+:${PATH-}}"

## npm
NPM_PACKAGES="${HOME%/}"'/.npm-packages' &&
  export NPM_PACKAGES
test -d "${NPM_PACKAGES-}"'/bin' &&
  PATH="${PATH:+${PATH-}:}${NPM_PACKAGES-}"'/bin'
test -d "${NPM_PACKAGES-}"'/share/man' &&
  MANPATH="${MANPATH:+${MANPATH-}:}${NPM_PACKAGES-}"'/share/man'

zstyle ':completion:*' special-dirs false
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format %B%F"{green}"%d%f%b

## plugin: zsh-completions
test -d "${custom-}"'/plugins/zsh-completions/src' &&
  FPATH="${FPATH:+${FPATH-}:}${custom-}"'/plugins/zsh-completions/src' &&
  export FPATH

autoload -U compinit &&
  compinit

## Options
set \
  -o always_to_end \
  -o autocd \
  -o complete_in_word \
  -o dotglob \
  +o extended_history \
  +o flow_control \
  -o hist_ignore_dups \
  -o hist_ignore_space \
  -o histverify \
  -o interactive_comments \
  -o share_history

## C, C++
if test "$(command xcrun --show-sdk-path 2>/dev/null)" != ''; then
  CPATH="$(command xcrun --show-sdk-path)"'/usr/include'"${CPATH:+:${CPATH-}}"
  export CPATH
fi

## cpplint
# `$LIBRARY_PATH` || ld: library not found for -lSystem
test -d '/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib' &&
  LIBRARY_PATH='/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib'"${LIBRARY_PATH:+:${LIBRARY_PATH-}}" &&
  export LIBRARY_PATH

## Go
test "${GOPATH-}" != '' &&
  test -d "${GOPATH-}"'/bin' &&
  PATH="${GOPATH-}"'/bin'"${PATH:+:${PATH-}}"

## rbenv
test -d "${HOME%/}"'/.rbenv/shims' &&
  PATH="${HOME%/}"'/.rbenv/shims'"${PATH:+:${PATH-}}"

## PATHs
# prevent duplicate entries
case "${SHELL-}" in *zsh*)
  # shellcheck disable=SC3045
  export -U \
    PATH path \
    CDPATH cdpath \
    FPATH fpath \
    MANPATH manpath
  ;;
*) ;;
esac

## Powerlevel10k
# shellcheck disable=SC1094
. "${HOME%/}"'/.p10k.zsh' 2>/dev/null

## shell options
set_hyphen="${--}" &&
  export set_hyphen &&
  set_o="$(set +o)" &&
  export set_o
