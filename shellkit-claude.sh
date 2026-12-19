claude ()
{
    if [[ "$1" == "--update" ]]; then
        local repo="${CLAUDE_CODE_REPO:-$HOME/dev/src/github.com/r5sec5cyl/claude-code-contained}"
        (cd "$repo" && make build)
        return;
    fi;
    if [[ -f ".noai" ]]; then
        echo "AI tools disabled in this directory (.noai)" 1>&2;
        return 1;
    fi;
    mkdir -p "$HOME/.claude";
    docker run -it --rm --user "$(id -u):$(id -g)" -v "$(pwd):/app" -w /app -v "$HOME/.claude":/tmp/.claude -e CLAUDE_CONFIG_DIR=/tmp/.claude -e HOME=/tmp -e ANTHROPIC_BASE_URL="${ANTHROPIC_BASE_URL}" -e ANTHROPIC_AUTH_TOKEN="${ANTHROPIC_AUTH_TOKEN}" -e ANTHROPIC_API_KEY="${ANTHROPIC_API_KEY}" -e ANTHROPIC_MODEL="${ANTHROPIC_MODEL}" -e ANTHROPIC_DEFAULT_SONNET_MODEL="${ANTHROPIC_DEFAULT_SONNET_MODEL}" -e ANTHROPIC_DEFAULT_OPUS_MODEL="${ANTHROPIC_DEFAULT_OPUS_MODEL}" -e CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS="${CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS}" -e CLAUDE_CODE_SKIP_FAST_MODE_ORG_CHECK="${CLAUDE_CODE_SKIP_FAST_MODE_ORG_CHECK}" --entrypoint sh ghcr.io/meal/claude-code-cli:latest -c '
            ln -sf /tmp/.claude/claude.json /tmp/.claude.json 2>/dev/null
            exec claude "$@"
        ' -- "" "$@"
}
