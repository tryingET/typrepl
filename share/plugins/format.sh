#!/bin/bash
# Plugin: format - Advanced formatting and styling
# Commands: :style, :color, :font, :indent, :align

_typrepl_style() {
    local style="$1"
    
    case "$style" in
        academic)
            cat << 'EOF'
#set page(paper: "a4", margin: 1in)
#set text(font: "Times New Roman", size: 12pt)
#set par(justify: true, first-line-indent: 0.5in, line-spacing: 1.5)
#set heading(numbering: "1.1")
EOF
            ;;
        modern)
            cat << 'EOF'
#set page(paper: "a4", margin: 2cm)
#set text(font: "Inter", size: 11pt)
#set par(justify: true)
#show heading: it => {
  set text(font: "Inter", weight: "bold")
  it
}
EOF
            ;;
        code)
            cat << 'EOF'
#set page(paper: "a4", margin: 1.5cm)
#set text(font: "Fira Code", size: 10pt)
#set raw(theme: "base16-mocha")
#show raw: it => block(
  fill: luma(240),
  inset: 8pt,
  radius: 4pt,
  it
)
EOF
            ;;
        minimal)
            cat << 'EOF'
#set page(paper: "a4", margin: 3cm)
#set text(font: "Helvetica", size: 11pt)
#set par(justify: true)
EOF
            ;;
        report)
            cat << 'EOF'
#set page(paper: "a4", margin: (x: 1.5in, y: 1in))
#set text(font: "Garamond", size: 11pt)
#set par(justify: true, leading: 0.5em)
#set heading(numbering: "1.")
#show heading.where(level: 1): it => {
  set align(center)
  set text(size: 14pt, weight: "bold")
  it
}
EOF
            ;;
        letter)
            cat << 'EOF'
#set page(paper: "letter", margin: 1in)
#set text(font: "Libertinus Serif", size: 12pt)
#set par(justify: false)
EOF
            ;;
        book)
            cat << 'EOF'
#set page(paper: "a5", margin: (inside: 1.25in, outside: 0.75in, y: 0.75in))
#set text(font: "Libertinus Serif", size: 10pt)
#set par(justify: true, first-line-indent: 1em)
#set heading(numbering: "1.")
EOF
            ;;
        *)
            echo "Styles: academic | modern | code | minimal | report | letter | book"
            return 1
            ;;
    esac
    
    echo "Applied style: $style"
    compile
}

_typrepl_color() {
    local color="$1"
    local text="${*:2}"
    
    case "$color" in
        red) color="red" ;;
        blue) color="blue" ;;
        green) color="green" ;;
        yellow) color="yellow" ;;
        orange) color="orange" ;;
        purple) color="purple" ;;
        gray|grey) color="gray" ;;
        *)
            echo "Colors: red blue green yellow orange purple gray"
            echo "Usage: :color <color> <text>"
            return 1
            ;;
    esac
    
    echo "#text(fill: $color)[$text]" >> "$DOC"
    echo "Colored text added"
    compile
}

_typrepl_font() {
    local font="$1"
    local size="${2:-11pt}"
    
    echo "#set text(font: \"$font\", size: $size)" >> "$DOC"
    echo "Set font: $font at $size"
    compile
}

_typrepl_indent() {
    local type="$1"
    
    case "$type" in
        first)
            echo "#set par(first-line-indent: 1em)" >> "$DOC"
            ;;
        none)
            echo "#set par(first-line-indent: 0pt)" >> "$DOC"
            ;;
        block)
            echo "#set par(first-line-indent: 0pt)
#show par: set block(spacing: 0.5em)" >> "$DOC"
            ;;
        *)
            echo "Indent types: first | none | block"
            ;;
    esac
    
    compile
}

_typrepl_align() {
    local align="${1:-left}"
    
    case "$align" in
        left|right|center|justify)
            echo "#set align($align)" >> "$DOC"
            ;;
        *)
            echo "Align: left | right | center | justify"
            return 1
            ;;
    esac
    
    compile
}

_typrepl_spacing() {
    local type="$1"
    local value="$2"
    
    case "$type" in
        line)
            echo "#set par(line-spacing: ${value:-1.5})" >> "$DOC"
            ;;
        para)
            echo "#set par(spacing: ${value:-1em})" >> "$DOC"
            ;;
        before)
            echo "#set heading(above: ${value:-1em})" >> "$DOC"
            ;;
        after)
            echo "#set heading(below: ${value:-0.5em})" >> "$DOC"
            ;;
        *)
            echo "Spacing: line | para | before | after"
            echo "Usage: :spacing line 1.5"
            ;;
    esac
    
    compile
}

_typrepl_columns() {
    local count="${1:-2}"
    
    echo "#set page(columns: $count)" >> "$DOC"
    echo "Set $count columns"
    compile
}
