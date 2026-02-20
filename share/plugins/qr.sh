#!/bin/bash
# Plugin: qr - Generate QR codes
# Requires: qrencode
# Adds: :qr <text>

_typrepl_qr() {
    local text="$1"
    if [ -z "$text" ]; then
        echo "Usage: :qr <text or url>"
        return
    fi
    
    if ! command -v qrencode &>/dev/null; then
        echo "Install qrencode: pacman -S qrencode"
        return
    fi
    
    local qrfile="$TMPDIR/qr.png"
    qrencode -o "$qrfile" -s 10 -m 2 "$text"
    
    cat >> "$DOC" << EOF
#figure(
  image("$qrfile", width: 30%),
  caption: [QR: $text],
)
EOF
    
    cecho success "QR code generated for: $text"
    compile
}
