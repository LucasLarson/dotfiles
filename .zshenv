#!/usr/bin/env sh

## Dotfiles and templates
mkdir -p -- "${HOME%/}"'/Documents/dotfiles' &&
  DOTFILES="${HOME%/}"'/Documents/dotfiles' &&
  export DOTFILES &&
  mkdir -p -- "${DOTFILES-}"'/custom' &&
  custom="${DOTFILES-}"'/custom' &&
  export custom &&
  mkdir -p -- "${DOTFILES-}"'/../Code/Template' &&
  TEMPLATE="${DOTFILES-}"'/../Code/Template' &&
  export TEMPLATE &&
  mkdir -p -- "${DOTFILES-}"'/../Code/Default' &&
  DEFAULT="${DOTFILES-}"'/../Code/Default' &&
  export DEFAULT

## XDG
# https://specifications.freedesktop.org/basedir-spec/0.7/ar01s03.html
mkdir -p -- "${HOME%/}"'/.local/share' &&
  XDG_DATA_HOME="${HOME%/}"'/.local/share' &&
  export XDG_DATA_HOME
mkdir -p -- "${HOME%/}"'/.config' &&
  XDG_CONFIG_HOME="${HOME%/}"'/.config' &&
  export XDG_CONFIG_HOME
mkdir -p -- "${HOME%/}"'/.local/state' &&
  XDG_STATE_HOME="${HOME%/}"'/.local/state' &&
  export XDG_STATE_HOME
mkdir -p -- '/usr/local/share' &&
  XDG_DATA_DIRS="${XDG_DATA_DIRS:+${XDG_DATA_DIRS-}:}"'/usr/local/share' &&
  export XDG_DATA_DIRS
mkdir -p -- '/usr/share' &&
  # this trailing slash is prescribed
  XDG_DATA_DIRS="${XDG_DATA_DIRS:+${XDG_DATA_DIRS-}:}"'/usr/share/' &&
  export XDG_DATA_DIRS
mkdir -p -- '/etc/xdg' &&
  XDG_CONFIG_DIRS='/etc/xdg' &&
  export XDG_CONFIG_DIRS
mkdir -p -- "${HOME%/}"'/.cache' &&
  XDG_CACHE_HOME="${HOME%/}"'/.cache' &&
  export XDG_CACHE_HOME &&
  touch -- "${XDG_CACHE_HOME-}"'/p10k-instant-prompt-'"${LOGNAME:-${USER:-${USERNAME-}}}"'.zsh'

# `XDG_RUNTIME_DIR` has no default and requires `700` permissions
mkdir -p -- "${TMPDIR:-${TEMP:-${TMP:-/tmp}}}"'/xdg_runtime_dir-'"${LOGNAME:-${USER:-${USERNAME-}}}" &&
  chmod -- 700 "${TMPDIR:-${TEMP:-${TMP:-/tmp}}}"'/xdg_runtime_dir-'"${LOGNAME:-${USER:-${USERNAME-}}}" &&
  XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:=${TMPDIR:-${TEMP:-${TMP:-/tmp}}}/xdg_runtime_dir-${LOGNAME:-${USER:-${USERNAME-}}}}" &&
  export XDG_RUNTIME_DIR

## $CDPATH
CDPATH="${CDPATH:+${CDPATH-}:}${HOME%/}" &&
  export CDPATH

## Git
GIT_MERGE_VERBOSITY=4 &&
  export GIT_MERGE_VERBOSITY

## GitHub
GITHUB_ORG="${LOGNAME:-${USER:-${USERNAME-}}}" &&
  export GITHUB_ORG

## GitLab
# for `gitlab_create_repository`
GITLAB_USERNAME="${LOGNAME:-${USER:-${USERNAME-}}}" &&
  export GITLAB_USERNAME

## Go
GOPATH="${HOME%/}"'/.go' &&
  export GOPATH

## iCloud
test -d "${HOME%/}"'/Library/Mobile Documents' &&
  ICLOUD="${HOME%/}"'/Library/Mobile Documents' &&
  export ICLOUD

## Input Field Separators
# https://unix.stackexchange.com/a/220658
# https://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html#tag_18_05_03
IFS="$(printf -- ' \t\n|')" &&
  IFS="${IFS%'|'}" &&
  export IFS

## Locale
LANG='en_US.UTF-8' &&
  export LANG
LC_ALL="${LANG-}" &&
  export LC_ALL

## PAGER
PAGER='less --file-size --ignore-case' &&
  export PAGER
MANPAGER="${PAGER-}" &&
  export MANPAGER

## POSIX
# activated when set to any value (even empty)
# https://gnu.org/s/autoconf/manual/autoconf#index-POSIXLY_005fCORRECT
POSIXLY_CORRECT="${POSIXLY_CORRECT:-1}" &&
  export POSIXLY_CORRECT

## Rust
# https://github.com/mkrasnitski/git-power-rs/tree/2fc2906#installing
CARGO_HOME="${HOME%/}"'/.cargo' &&
  export CARGO_HOME

## SSH, GPG
find -- \
  "${DOTFILES-}"'/.gnupg' \
  "${DOTFILES-}"'/.ssh' \
  "${HOME%/}"'/.gnupg' \
  "${HOME%/}"'/.ssh' \
  -path "${DOTFILES-}"'/.gnupg/*' -prune -o \
  -path "${DOTFILES-}"'/.ssh/*' -prune -o \
  -path "${HOME%/}"'/.gnupg/*' -prune -o \
  -path "${HOME%/}"'/.ssh/*' -prune -o \
  -type d \
  -print 2>/dev/null |
  while IFS='' read -r -- directory; do
    find -- "${directory-}" \
      -type f \
      -exec chmod -- 600 {} +
    find -- "${directory-}" \
      -name '*.pub' \
      -type f \
      -exec chmod -- 644 {} +
    find -- "${directory-}" \
      -type d \
      -exec chmod -- 700 {} +
  done
# GPG
GPG_TTY="${TTY-}" &&
  export GPG_TTY

## private
# shellcheck disable=SC1091
touch -- "${HOME%/}"'/.env' &&
  chmod -- 400 "${HOME%/}"'/.env' &&
  . "${HOME%/}"'/.env'
