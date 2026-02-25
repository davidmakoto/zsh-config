# Cursor Agent (ca)
ca() {
    local -A opts
    zparseopts -D -E g=opts x=opts l=opts

    local prompt="$1"
    local model="auto"
    [[ -n "$opts[-x]" ]] && model="claude-opus-4"
    [[ -n "$opts[-g]" ]] && model="claude-sonnet-4.5"

    local log_file="$HOME/.cursor_agent_log.txt"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    if [[ -n "$opts[-l]" && -f "$log_file" ]]; then
        local last_output=$(tail -n 2 "$log_file" | grep "OUTPUT:" | sed 's/OUTPUT: //')
        prompt="$prompt\n\nPrevious output: $last_output"
    fi

    echo "[$timestamp] INPUT: $prompt" >> "$log_file"
    local output=$(cursor-agent -p "pls format response in markdown to be output in glow. $prompt" --model "$model")
    echo "[$timestamp] OUTPUT: $output" >> "$log_file"
    echo "" >> "$log_file"
    echo "$output" | glow
}

# Ollama (ol)
ol() {
    local -A opts
    zparseopts -D -E g=opts x=opts l=opts m:=opts

    local model="llama3"
    [[ -n "$opts[-x]" ]] && model="deepseek-r1:7b"
    [[ -n "$opts[-g]" ]] && model="qwen2.5:14b"
    [[ -n "$opts[-m]" ]] && model="$opts[-m]"

    local prompt="$*"
    local log_file="$HOME/.ollama_log.txt"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    if [[ -n "$opts[-l]" && -f "$log_file" ]]; then
        local last_output=$(tail -n 2 "$log_file" | grep "OUTPUT:" | sed 's/OUTPUT: //')
        prompt="$prompt\n\nPrevious output: $last_output"
    fi

    echo "[$timestamp] INPUT: $prompt" >> "$log_file"
    local output=$(ollama run "$model" "$prompt")
    echo "[$timestamp] OUTPUT: $output" >> "$log_file"
    echo "" >> "$log_file"
    echo "$output" | glow
}

alias claude-up="nvm use node; devcontainer up --workspace-folder .; devcontainer exec --workspace-folder . claude --dangerously-skip-permissions"
