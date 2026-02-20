#!/bin/bash
# Plugin: writing - Writing mode with focus timer
# Commands: :focus [minutes], :words, :session

_typrepl_focus_start=""
_typrepl_focus_duration=25
_typrepl_session_words=0

_typrepl_focus() {
    local minutes="${1:-25}"
    _typrepl_focus_duration=$minutes
    _typrepl_focus_start=$(date +%s)
    _typrepl_session_words=$(wc -w < "$TXT" 2>/dev/null || echo "0")
    
    echo ""
    echo "╔════════════════════════════════════════╗"
    echo "║        FOCUS MODE - ${minutes} minutes           ║"
    echo "╚════════════════════════════════════════╝"
    echo ""
    echo "Started at: $(date +%H:%M:%S)"
    echo "Goal: Write without distractions"
    echo ""
    echo "Type :status to check progress"
    echo "Type :endfocus to end early"
}

_typrepl_status() {
    if [ -z "$_typrepl_focus_start" ]; then
        echo "Not in focus mode. Start with :focus [minutes]"
        return
    fi
    
    local now=$(date +%s)
    local elapsed=$(( (now - _typrepl_focus_start) / 60 ))
    local remaining=$(( _typrepl_focus_duration - elapsed ))
    local current_words=$(wc -w < "$TXT" 2>/dev/null || echo "0")
    local words_written=$(( current_words - _typrepl_session_words ))
    
    echo ""
    echo "Focus Session Status"
    echo "───────────────────────────────────"
    echo "Elapsed:   ${elapsed} minutes"
    echo "Remaining: ${remaining} minutes"
    echo "Words:     ${words_written} written this session"
    
    if [ $remaining -le 0 ]; then
        echo ""
        cecho success "🎉 Focus session complete!"
        echo "You wrote $words_written words"
        _typrepl_focus_start=""
    fi
}

_typrepl_endfocus() {
    if [ -z "$_typrepl_focus_start" ]; then
        echo "Not in focus mode"
        return
    fi
    
    local now=$(date +%s)
    local elapsed=$(( (now - _typrepl_focus_start) / 60 ))
    local current_words=$(wc -w < "$TXT" 2>/dev/null || echo "0")
    local words_written=$(( current_words - _typrepl_session_words ))
    
    echo ""
    echo "Focus session ended"
    echo "Duration: ${elapsed} minutes"
    echo "Words written: $words_written"
    
    _typrepl_focus_start=""
}
