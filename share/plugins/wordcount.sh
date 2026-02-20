#!/bin/bash
# Plugin: wordcount - Word count goals
# Adds: :goal <number> - Set word goal
# Adds: :progress - Show progress

_typrepl_wordcount_goal=""
_typrepl_wordcount_file="$CONFIG_DIR/wordgoal.txt"

_typrepl_goal() {
    local target="$1"
    if [ -z "$target" ]; then
        if [ -f "$_typrepl_wordcount_file" ]; then
            target=$(cat "$_typrepl_wordcount_file")
            echo "Current goal: $target words"
        else
            echo "Usage: :goal <number>"
        fi
        return
    fi
    
    echo "$target" > "$_typrepl_wordcount_file"
    _typrepl_wordcount_goal="$target"
    cecho success "Goal set: $target words"
}

_typrepl_progress() {
    if [ ! -f "$_typrepl_wordcount_file" ]; then
        echo "No goal set. Use :goal <number>"
        return
    fi
    
    local goal=$(cat "$_typrepl_wordcount_file")
    local current=$(wc -w < "$TXT" 2>/dev/null || echo "0")
    local percent=$((current * 100 / goal))
    local bar_width=30
    local filled=$((percent * bar_width / 100))
    local empty=$((bar_width - filled))
    
    echo ""
    echo "Progress: $current / $goal words ($percent%)"
    printf "["
    printf "%${filled}s" | tr ' ' '█'
    printf "%${empty}s" | tr ' ' '░'
    printf "]\n"
    echo ""
    
    if [ "$current" -ge "$goal" ]; then
        cecho success "🎉 Goal reached!"
    else
        local remaining=$((goal - current))
        echo "$remaining words remaining"
    fi
}
