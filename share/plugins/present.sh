#!/bin/bash
# Plugin: present - Presentation helpers
# Commands: :slide, :pause, :anim

_typrepl_slide() {
    cat << 'EOF' >> "$DOC"

#pagebreak()

= Slide Title

Content here.
EOF
    echo "Added new slide"
    compile
}

_typrepl_pause() {
    # For reveals (requires polylux or similar package)
    cat << 'EOF' >> "$DOC"

#pause

EOF
    echo "Added pause (requires presentation package)"
}

_typrepl_anim() {
    local type="$1"
    case "$type" in
        list)
            cat << 'EOF'
#show: item => {
  set align(left)
  item
}
#animation.list[
  - First point appears
  - Then second
  - Finally third
]
EOF
            ;;
        fade)
            echo "#animation.fade[Content fades in]" >> "$DOC"
            ;;
        *)
            echo "Animation types: list | fade"
            echo "Note: Requires @preview/polylux or similar package"
            ;;
    esac
}

_typrepl_notes() {
    cat << 'EOF'
// Speaker notes (hidden from slides)
#show: notes => {
  // Notes appear in presenter mode only
}
EOF
    echo "Added speaker notes template"
}
