#!/bin/bash
# Plugin: images - Image helpers
# Commands: :img <file>, :imggrid, :resize

_typrepl_img() {
    local file="$1"
    local caption="${2:-Figure}"
    
    if [ -z "$file" ]; then
        echo "Usage: :img <file> [caption]"
        return 1
    fi
    
    cat << EOF >> "$DOC"
#figure(
  image("$file", width: 80%),
  caption: [$caption],
) <fig:${file%.*}>
EOF
    echo "Added image: $file"
    compile
}

_typrepl_imggrid() {
    local cols="${1:-2}"
    cat << EOF >> "$DOC"
#grid(
  columns: $cols,
  gutter: 1em,
  [ image("img1.png") ],
  [ image("img2.png") ],
)
EOF
    echo "Added image grid ($cols columns)"
    compile
}

_typrepl_resize() {
    local width="${1:-50%}"
    echo "#image(\"image.png\", width: $width)" >> "$DOC"
    echo "Set image width: $width"
    compile
}

_typrepl_svg() {
    echo "#image(\"diagram.svg\")" >> "$DOC"
    echo "Added SVG image"
    compile
}

_typrepl_caption() {
    local text="$*"
    cat << EOF >> "$DOC"
#figure(
  image("image.png"),
  caption: [$text],
)
EOF
    echo "Added figure with caption"
    compile
}
