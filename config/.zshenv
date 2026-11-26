# デフォルトエディタ (yazi の $EDITOR オープナーなどが参照する)
export EDITOR="${EDITOR:-nvim}"

# Ubuntu's /etc/zsh/zshrc leaves compinit to our interactive configuration.
skip_global_compinit=1

# Base PATH, highest priority first. (N-/) keeps existing directories only.
typeset -U PATH path
path=(
    "$HOME/go/bin"(N-/)
    /usr/local/go/bin(N-/)
    "$HOME/.local/bin"(N-/)
    "${path[@]}"
)

# Rust
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Android Studio
if [ -d "/usr/local/android-studio/jbr" ]; then
    export JAVA_HOME=/usr/local/android-studio/jbr
    export PATH="$JAVA_HOME/bin:$PATH"
fi

# Devbox global packages. Reuse the inherited profile while its bin is on PATH.
if [[ ! -d ${DOTFILES_DEVBOX_GLOBAL_BIN:-} || ${path[(Ie)$DOTFILES_DEVBOX_GLOBAL_BIN]} == 0 ]] \
    && command -v devbox >/dev/null 2>&1 \
    && devbox global list >/dev/null 2>&1 \
    && _devbox_shellenv=$(devbox global shellenv 2>/dev/null) \
    && eval "$_devbox_shellenv" \
    && [[ -n ${DEVBOX_PACKAGES_DIR:-} ]]; then
    export DOTFILES_DEVBOX_GLOBAL_BIN="$DEVBOX_PACKAGES_DIR/bin"
fi
unset _devbox_shellenv

# Local override
[ -f "$HOME/.zshenv.local" ] && source "$HOME/.zshenv.local"
