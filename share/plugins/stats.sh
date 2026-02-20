#!/bin/bash
# Plugin: stats - Writing statistics dashboard
# Commands: :stats, :daily, :streak

_typrepl_stats_file="$CONFIG_DIR/stats.txt"

_typrepl_stats() {
    local words=$(wc -w < "$TXT" 2>/dev/null || echo "0")
    local chars=$(wc -c < "$TXT" 2>/dev/null || echo "0")
    local lines=$(wc -l < "$DOC" 2>/dev/null || echo "0")
    local pages=$(pdfinfo "$PDF" 2>/dev/null | grep "Pages:" | awk '{print $2}' || echo "?")
    
    # Calculate reading time (200 words/min)
    local read_time=$(( words / 200 ))
    [ $read_time -lt 1 ] && read_time=1
    
    echo "╔══════════════════════════════════════════╗"
    echo "║          Document Statistics             ║"
    echo "╠══════════════════════════════════════════╣"
    printf "║  %-20s %15s ║\n" "Words" "$words"
    printf "║  %-20s %15s ║\n" "Characters" "$chars"
    printf "║  %-20s %15s ║\n" "Lines" "$lines"
    printf "║  %-20s %15s ║\n" "Pages" "$pages"
    printf "║  %-20s %15s ║\n" "Reading time" "${read_time} min"
    printf "║  %-20s %15s ║\n" "Compile time" "${LAST_COMPILE_TIME}ms"
    echo "╚══════════════════════════════════════════╝"
}

_typrepl_daily() {
    mkdir -p "$CONFIG_DIR"
    
    local today=$(date +%Y-%m-%d)
    local words=$(wc -w < "$TXT" 2>/dev/null || echo "0")
    
    # Append to daily log
    echo "$today $words" >> "$_typrepl_stats_file"
    
    # Show today's progress
    local today_words=$(grep "^$today" "$_typrepl_stats_file" 2>/dev/null | tail -1 | awk '{print $2}')
    
    echo "Today: $today_words words"
    
    # Show last 7 days
    echo ""
    echo "Last 7 days:"
    tail -7 "$_typrepl_stats_file" 2>/dev/null | while read date w; do
        local bar=$(printf '█%.0s' $(seq 1 $((w/100)))) 
        printf "  %s %5s %s\n" "$date" "$w" "$bar"
    done
}

_typrepl_streak() {
    local streak=0
    local prev=""
    
    sort -r "$_typrepl_stats_file" 2>/dev/null | while read date words; do
        [ "$date" = "$prev" ] && continue
        prev="$date"
        
        if [ $streak -eq 0 ]; then
            local today=$(date +%Y-%m-%d)
            local yesterday=$(date -d "yesterday" +%Y-%m-%d 2>/dev/null || date -v-1d +%Y-%m-%d 2>/dev/null)
            
            if [ "$date" = "$today" ] || [ "$date" = "$yesterday" ]; then
                ((streak++))
            else
                break
            fi
        else
            local expected=$(date -d "$prev - 1 day" +%Y-%m-%d 2>/dev/null || date -v-1d -j -f "%Y-%m-%d" "$prev" +%Y-%m-%d 2>/dev/null)
            [ "$date" = "$expected" ] && ((streak++)) || break
        fi
    done
    
    echo "🔥 Current streak: $streak days"
}
