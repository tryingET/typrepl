#!/bin/bash
# Plugin: review - Document review and commenting
# Commands: :comment, :todo, :review, :accept, :issues

_typrepl_comment() {
    local text="$*"
    
    if [ -z "$text" ]; then
        cat << 'EOF'
// REVIEW: This needs review
EOF
    else
        echo "// REVIEW: $text" >> "$DOC"
    fi
    echo "Added review comment"
    compile
}

_typrepl_todo() {
    local text="$*"
    
    if [ -z "$text" ]; then
        cat << 'EOF'
// TODO: Task to complete
EOF
    else
        echo "// TODO: $text" >> "$DOC"
    fi
    echo "Added TODO"
    compile
}

_typrepl_review() {
    load_doc_lines
    
    echo "Review Items:"
    echo "═══════════════════════════════════════════════════"
    
    local todos=0
    local reviews=0
    local fixmes=0
    
    for i in "${!DOC_LINES[@]}"; do
        local line="${DOC_LINES[$i]}"
        local linenum=$((i + 1))
        
        if [[ "$line" =~ TODO ]]; then
            ((todos++))
            printf "$(c warn)TODO$(c default) L%d: %s\n" "$linenum" "$line"
        elif [[ "$line" =~ REVIEW ]]; then
            ((reviews++))
            printf "$(c info)REVIEW$(c default) L%d: %s\n" "$linenum" "$line"
        elif [[ "$line" =~ FIXME ]]; then
            ((fixmes++))
            printf "$(c error)FIXME$(c default) L%d: %s\n" "$linenum" "$line"
        fi
    done
    
    echo "═══════════════════════════════════════════════════"
    echo "Summary: $todos TODOs, $reviews reviews, $fixmes FIXMEs"
}

_typrepl_accept() {
    # Remove review comment at current line
    load_doc_lines
    local line="${DOC_LINES[$((CURRENT_LINE-1))]}"
    
    if [[ "$line" =~ (TODO|REVIEW|FIXME) ]]; then
        # Remove the comment
        DOC_LINES[$((CURRENT_LINE-1))]=""
        save_doc_lines
        echo "Accepted and removed"
        compile
    else
        echo "No review item on current line"
    fi
}

_typrepl_issues() {
    load_doc_lines
    
    echo "Document Issues:"
    echo "═══════════════════════════════════════════════════"
    
    local issues=0
    
    for i in "${!DOC_LINES[@]}"; do
        local line="${DOC_LINES[$i]}"
        local linenum=$((i + 1))
        
        # Check for common issues
        
        # Unclosed braces
        local open_braces=$(echo "$line" | grep -o '{' | wc -l)
        local close_braces=$(echo "$line" | grep -o '}' | wc -l)
        if [ $open_braces -ne $close_braces ]; then
            ((issues++))
            printf "L%d: Mismatched braces: %s\n" "$linenum" "$line"
        fi
        
        # Unclosed brackets
        local open_brackets=$(echo "$line" | grep -o '\[' | wc -l)
        local close_brackets=$(echo "$line" | grep -o '\]' | wc -l)
        if [ $open_brackets -ne $close_brackets ]; then
            ((issues++))
            printf "L%d: Mismatched brackets: %s\n" "$linenum" "$line"
        fi
        
        # Unclosed math
        local math_dollars=$(echo "$line" | grep -o '\$' | wc -l)
        if [ $((math_dollars % 2)) -ne 0 ]; then
            ((issues++))
            printf "L%d: Unclosed math: %s\n" "$linenum" "$line"
        fi
        
        # Very long lines
        if [ ${#line} -gt 120 ]; then
            ((issues++))
            printf "L%d: Line too long (%d chars)\n" "$linenum" "${#line}"
        fi
    done
    
    echo "═══════════════════════════════════════════════════"
    
    if [ $issues -eq 0 ]; then
        cecho success "No issues found!"
    else
        echo "Found $issues potential issues"
    fi
}

_typrepl_annotation() {
    local text="$*"
    
    cat << EOF >> "$DOC"
#annotate(body: [
  $text
])[
  Content here
]
EOF
    echo "Added annotation (requires annotation package)"
    compile
}
