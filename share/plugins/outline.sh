#!/bin/bash
# Plugin: outline - Document outline and structure tools
# Commands: :outline, :toc, :reorder, :promote, :demote

_typrepl_outline() {
    load_doc_lines
    
    echo "Document Outline:"
    echo "═══════════════════════════════════════════════════"
    
    local section_num=0
    local subsection_num=0
    local subsubsection_num=0
    
    for i in "${!DOC_LINES[@]}"; do
        local line="${DOC_LINES[$i]}"
        local linenum=$((i + 1))
        
        if [[ "$line" =~ ^(=+)\ (.+) ]]; then
            local level=${#BASH_REMATCH[1]}
            local title="${BASH_REMATCH[2]}"
            
            case $level in
                1) 
                    ((section_num++))
                    subsection_num=0
                    subsubsection_num=0
                    printf "%3d. %s\n" "$section_num" "$title"
                    printf "     $(c line)L%d$(c default)\n" "$linenum"
                    ;;
                2)
                    ((subsection_num++))
                    subsubsection_num=0
                    printf "     %d.%d %s\n" "$section_num" "$subsection_num" "$title"
                    printf "         $(c line)L%d$(c default)\n" "$linenum"
                    ;;
                3)
                    ((subsubsection_num++))
                    printf "     %d.%d.%d %s\n" "$section_num" "$subsection_num" "$subsubsection_num" "$title"
                    printf "             $(c line)L%d$(c default)\n" "$linenum"
                    ;;
            esac
        fi
    done
    
    echo "═══════════════════════════════════════════════════"
}

_typrepl_toc() {
    load_doc_lines
    
    # Generate a table of contents block
    local toc=""
    
    for i in "${!DOC_LINES[@]}"; do
        local line="${DOC_LINES[$i]}"
        
        if [[ "$line" =~ ^(=+)\ (.+) ]]; then
            local level=${#BASH_REMATCH[1]}
            local title="${BASH_REMATCH[2]}"
            local indent=$(printf '%*s' $((level * 2)) '')
            toc+="$indent- $title\n"
        fi
    done
    
    if [ -n "$toc" ]; then
        echo "Generated TOC:"
        echo "───────────────"
        echo -e "$toc"
        echo "───────────────"
        echo ""
        read -p "Insert TOC at cursor? [y/N] " c
        if [[ "$c" =~ ^[yY] ]]; then
            # Insert TOC using Typst's outline
            echo "#outline()" >> "$DOC"
            echo "TOC inserted"
            compile
        fi
    else
        echo "No headings found"
    fi
}

_typrepl_reorder() {
    load_doc_lines
    
    echo "Current sections:"
    local -a sections=()
    local -a section_lines=()
    
    for i in "${!DOC_LINES[@]}"; do
        if [[ "${DOC_LINES[$i]}" =~ ^=\  ]]; then
            sections+=("${DOC_LINES[$i]}")
            section_lines+=($i)
        fi
    done
    
    for i in "${!sections[@]}"; do
        printf "%d. %s\n" "$((i+1))" "${sections[$i]#= }"
    done
    
    echo ""
    echo "Usage: :move <from> <to>"
    echo "Example: :move 1 3 - moves section 1 after section 3"
}

_typrepl_move() {
    local from="$1"
    local to="$2"
    
    # This would require more complex implementation
    echo "Section reordering not yet implemented"
    echo "Use :snipsave and manual reordering for now"
}

_typrepl_promote() {
    # Decrease heading level (== becomes =)
    load_doc_lines
    local line="${DOC_LINES[$((CURRENT_LINE-1))]}"
    
    if [[ "$line" =~ ^(=+)\ (.+) ]]; then
        local level=${#BASH_REMATCH[1]}
        local title="${BASH_REMATCH[2]}"
        
        if [ $level -gt 1 ]; then
            local new_level=$((level - 1))
            local new_heading=$(printf '=%.0s' $(seq 1 $new_level))
            DOC_LINES[$((CURRENT_LINE-1))]="$new_heading $title"
            save_doc_lines
            echo "Promoted: $title"
            compile
        else
            echo "Already at top level"
        fi
    else
        echo "Not a heading"
    fi
}

_typrepl_demote() {
    # Increase heading level (= becomes ==)
    load_doc_lines
    local line="${DOC_LINES[$((CURRENT_LINE-1))]}"
    
    if [[ "$line" =~ ^(=+)\ (.+) ]]; then
        local level=${#BASH_REMATCH[1]}
        local title="${BASH_REMATCH[2]}"
        
        if [ $level -lt 6 ]; then
            local new_level=$((level + 1))
            local new_heading=$(printf '=%.0s' $(seq 1 $new_level))
            DOC_LINES[$((CURRENT_LINE-1))]="$new_heading $title"
            save_doc_lines
            echo "Demoted: $title"
            compile
        else
            echo "Already at deepest level"
        fi
    else
        echo "Not a heading"
    fi
}
