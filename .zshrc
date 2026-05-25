_zsh_ui_enabled() {
  [[ -o interactive ]]
}

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if _zsh_ui_enabled && [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

[[ -r "$HOME/.privite_profile" ]] && source "$HOME/.privite_profile"
##################
#common
##################
export LANG=zh_CN.UTF-8
export LC_CTYPE=zh_CN.UTF-8
export LC_ALL=zh_CN.UTF-8

typeset -U path PATH

path_prepend() {
  local dir
  local -a new_paths=()
  for dir in "$@"; do
    [[ -d "$dir" ]] && new_paths+=("$dir")
  done
  path=($new_paths $path)
}

path_append() {
  local dir
  local -a new_paths=()
  for dir in "$@"; do
    [[ -d "$dir" ]] && new_paths+=("$dir")
  done
  path+=($new_paths)
}

path_remove_missing() {
  local dir
  local -a existing_paths=()
  for dir in $path; do
    [[ -d "$dir" ]] && existing_paths+=("$dir")
  done
  path=($existing_paths)
}


##################
#go
##################
export GOPATH=$HOME/go
#export GOROOT=/usr/local/opt/go@1.14/libexec
#export GOROOT=/opt/homebrew/Cellar/go@1.20/1.20.7/libexec
#export GOROOT=/opt/homebrew/opt/go@1.17/libexec
#export GOROOT=/opt/homebrew/opt/go@1.22/libexec
#export GOROOT=/opt/homebrew/opt/go@1.23/libexec
export GOROOT=/opt/homebrew/opt/go@1.24/libexec
#export GOROOT=$HOME/go/src/github.com/golang/go
export GOBIN=$GOPATH/bin
path_append "$GOBIN" "$GOROOT/bin" "/opt/homebrew/opt/cliproxyapi/bin"

##################
#python
##################
export PIP_PATH=$HOME/Library/Python/3.9/bin
path_append "$PIP_PATH"


##################
#zsh
##################
# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

if _zsh_ui_enabled; then
  plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
  )
  [[ -r "$ZSH/oh-my-zsh.sh" ]] && source "$ZSH/oh-my-zsh.sh"
  incr_plugins=(~/.oh-my-zsh/plugins/incr/incr*.zsh(N))
  if (( ${#incr_plugins[@]} )); then
    source "${incr_plugins[1]}"
  fi
fi

[[ -r "$HOME/.fzf.zsh" ]] && source "$HOME/.fzf.zsh"
[[ -r /usr/local/etc/profile.d/autojump.sh ]] && source /usr/local/etc/profile.d/autojump.sh
[[ -r "$HOME/z.sh" ]] && source "$HOME/z.sh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
if _zsh_ui_enabled && [[ -r "$HOME/.p10k.zsh" ]]; then
  source "$HOME/.p10k.zsh"
fi

alias jump='$HOME/.ssh/login_inner'
path_prepend "/usr/local/opt/gnu-sed/libexec/gnubin"
alias tnew="tmux new -s"


if command -v thefuck >/dev/null 2>&1; then
  eval "$(thefuck --alias)"
fi
path_prepend "/usr/local/opt/lua@5.3/bin" "$HOME/ssh_shell/lg_shell"
alias n="/opt/homebrew/bin/nvim"
export VISUAL=/opt/homebrew/bin/nvim
export EDITOR=/opt/homebrew/bin/nvim
path_prepend "/opt/homebrew/opt/mysql-client/bin"

export PAGEPOP_NO_PROXY="127.0.0.1,localhost,host.docker.internal,kubernetes.docker.internal,10.0.0.8,10.0.48.6,10.0.48.12,10.0.96.2,10.0.96.3,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16,.jianpian.cn,.meipian.me,.ep.test,mcp.stripe.com,gitlab.epian1.com"
export NO_PROXY="$PAGEPOP_NO_PROXY"
export no_proxy="$PAGEPOP_NO_PROXY"

setproxy() {
  export http_proxy=http://127.0.0.1:7890
  export https_proxy=http://127.0.0.1:7890
  unset all_proxy
  unset ALL_PROXY
  export NO_PROXY="$PAGEPOP_NO_PROXY"
  export no_proxy="$PAGEPOP_NO_PROXY"
  echo 'HTTP Proxy on'
}

#alias setproxy="export http_proxy=socks5://127.0.0.1:1090; export https_proxy=socks5://127.0.0.1:1090; echo 'HTTP Proxy on';"
unsetproxy() {
  unset http_proxy
  unset https_proxy
  unset all_proxy
  unset ALL_PROXY
  echo 'HTTP Proxy off'
}
alias vim=/opt/homebrew/bin/nvim


export FZF_DEFAULT_COMMAND='ag --hidden --ignore .git -l -g ""'
if command -v bat >/dev/null 2>&1; then
  export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --preview 'bat --style=numbers --color=always {} 2>/dev/null | head -500'"
else
  export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --preview 'sed -n \"1,500p\" {} 2>/dev/null'"
fi

export NVM_DIR="$HOME/.nvm"
load_nvm() {
  unset -f nvm node npm npx 2>/dev/null
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
  [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
}
nvm() { load_nvm; nvm "$@"; }
node() { load_nvm; node "$@"; }
npm() { load_nvm; npm "$@"; }
npx() { load_nvm; npx "$@"; }

[[ -r "/usr/local/etc/profile.d/bash_completion.sh"  ]] && . "/usr/local/etc/profile.d/bash_completion.sh"




#
path_append "$HOME/golandlanuncher" "/Applications/PyCharm CE.app/Contents/MacOS"

#kubectl
# Keep caller-supplied kubeconfigs and append local defaults used on this Mac.
kubeconfig_append() {
  local kubeconfig_file
  for kubeconfig_file in "$@"; do
    [[ -r "$kubeconfig_file" ]] || continue
    if [[ -n "$KUBECONFIG" ]]; then
      case ":$KUBECONFIG:" in
        *":$kubeconfig_file:"*) ;;
        *) export KUBECONFIG="${KUBECONFIG}:${kubeconfig_file}" ;;
      esac
    else
      export KUBECONFIG="$kubeconfig_file"
    fi
  done
}
kubeconfig_append "$HOME/.kube/config" "$HOME/.kube/config-prod"
unset -f kubeconfig_append
alias k=kubectl
alias gwt='git worktree'
alias kctx=kubectx
alias kns=kubens
#source <(kubectl completion zsh)


export GONOPROXY="gitlab.meipian.cn,gitlab.epian1.com"
export GONOSUMDB="gitlab.meipian.cn,gitlab.epian1.com"
export GOPRIVATE="gitlab.meipian.cn,gitlab.epian1.com"
export GOPROXY="https://goproxy.cn,direct"

export GIT_TERMINAL_PROMPT=1
path_prepend "/opt/homebrew/opt/protobuf@29/bin" "$HOME/.local/bin"
path_remove_missing

# Legacy mixed GPT-5.4 mappings kept for reference. They conflict with the
# current proxy-backed Mimo model setup and can cause Claude Code to request an
# unsupported provider/model combination such as `gpt-5.4(high)`.
unset ANTHROPIC_DEFAULT_OPUS_MODEL
unset ANTHROPIC_DEFAULT_SONNET_MODEL
unset ANTHROPIC_DEFAULT_HAIKU_MODEL
unset ANTHROPIC_DEFAULT_OPUS_MODEL_NAME
unset ANTHROPIC_DEFAULT_OPUS_MODEL_DESCRIPTION
unset ANTHROPIC_DEFAULT_SONNET_MODEL_NAME
unset ANTHROPIC_DEFAULT_SONNET_MODEL_DESCRIPTION
unset ANTHROPIC_DEFAULT_HAIKU_MODEL_NAME
unset ANTHROPIC_DEFAULT_HAIKU_MODEL_DESCRIPTION
#export ANTHROPIC_DEFAULT_OPUS_MODEL='gpt-5.4(xhigh)'
#export ANTHROPIC_DEFAULT_SONNET_MODEL='gpt-5.4(high)'
#export ANTHROPIC_DEFAULT_HAIKU_MODEL='gpt-5.4(medium)'
#export ANTHROPIC_DEFAULT_OPUS_MODEL_NAME='GPT-5.4 XHigh'
#export ANTHROPIC_DEFAULT_OPUS_MODEL_DESCRIPTION='gpt-5.4 with extra-high reasoning'
#export ANTHROPIC_DEFAULT_SONNET_MODEL_NAME='GPT-5.4 High'
#export ANTHROPIC_DEFAULT_SONNET_MODEL_DESCRIPTION='gpt-5.4 with high reasoning'
#export ANTHROPIC_DEFAULT_HAIKU_MODEL_NAME='GPT-5.4 Medium'
#export ANTHROPIC_DEFAULT_HAIKU_MODEL_DESCRIPTION='gpt-5.4 with medium reasoning'

# Claude Code default model routing. Keep all slots aligned so the CLI does not
# fall back to a stale model alias from a different provider.
#export ANTHROPIC_DEFAULT_OPUS_MODEL='xiaomi/mimo-v2-pro'
#export ANTHROPIC_DEFAULT_SONNET_MODEL='xiaomi/mimo-v2-pro'
#export ANTHROPIC_DEFAULT_HAIKU_MODEL='xiaomi/mimo-v2-pro'
#export ANTHROPIC_DEFAULT_OPUS_MODEL_NAME='xiaomi/mimo-v2-pro'
#export ANTHROPIC_DEFAULT_OPUS_MODEL_DESCRIPTION='xiaomi/mimo-v2-pro'
#export ANTHROPIC_DEFAULT_SONNET_MODEL_NAME='xiaomi/mimo-v2-pro'
#export ANTHROPIC_DEFAULT_SONNET_MODEL_DESCRIPTION='xiaomi/mimo-v2-pro'
#export ANTHROPIC_DEFAULT_HAIKU_MODEL_NAME='xiaomi/mimo-v2-pro'
#export ANTHROPIC_DEFAULT_HAIKU_MODEL_DESCRIPTION='xiaomi/mimo-v2-pro'

# Codex CLI - 默认使用本地代理
function codex() {
  unset all_proxy
  unset ALL_PROXY
  # Pin Codex to the nvm install; /usr/local/bin/codex may point to an older
  # blocked binary and trigger macOS Gatekeeper.
  http_proxy=http://127.0.0.1:7890 \
    https_proxy=http://127.0.0.1:7890 \
    NO_PROXY="$NO_PROXY" \
    no_proxy="$NO_PROXY" \
    "$HOME/.nvm/versions/node/v24.14.0/bin/codex" "$@"
}

function claude() {
  unset all_proxy
  unset ALL_PROXY
  http_proxy=http://127.0.0.1:7890 \
    https_proxy=http://127.0.0.1:7890 \
    NO_PROXY="$NO_PROXY" \
    no_proxy="$NO_PROXY" \
    command claude "$@"
}

alias ssh-jumptest='ssh-jump-auto tx-test-web01'
alias ssh-jumppre='ssh-jump-auto tx-online-crond02'

# PagePop test defaults used by local skills.
export PAGEPOP_TEST_CHAT_UID=465561616
export PAGEPOP_PAYMENT_MOCK_UID=465561714
export PAGEPOP_REGISTER_TEST_BASE_PHONE=18311111111
export PAGEPOP_BROWSER_LOGIN_PHONE=18310588136
export PAGEPOP_TEST_VERIFICATION_CODE=123456

tmux_cd_session() {
  local target_dir="$1"
  local session_name="$2"

  cd "$target_dir" || return
  command tmux attach -t "$session_name" || command tmux new -s "$session_name"
}

cds() {
  tmux_cd_session /Users/liupengfei/epian/core/pagepop/feat-sse-api codex
}
cdx() {
  tmux_cd_session /Users/liupengfei/epian/core/pagepop/feat-front-components codex
}

cdauf() {
  tmux_cd_session /Users/liupengfei/epian/core/pagepop/feat-auto-update-fix auto-update-fix
}
