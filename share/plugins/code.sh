#!/bin/bash
# Plugin: code - Code block helpers
# Commands: :code <lang>, :py, :js, :rust, :bash

_typrepl_code() {
    local lang="${1:-text}"
    cat << EOF >> "$DOC"
\`\`\`$lang
// Your code here
\`\`\`
EOF
    echo "Added $lang code block"
    compile
}

_typrepl_py() {
    cat << 'EOF' >> "$DOC"
```python
def hello():
    print("Hello, World!")
```
EOF
    echo "Added Python code"
    compile
}

_typrepl_js() {
    cat << 'EOF' >> "$DOC"
```javascript
function hello() {
    console.log("Hello, World!");
}
```
EOF
    echo "Added JavaScript code"
    compile
}

_typrepl_rust() {
    cat << 'EOF' >> "$DOC"
```rust
fn main() {
    println!("Hello, World!");
}
```
EOF
    echo "Added Rust code"
    compile
}

_typrepl_bash() {
    cat << 'EOF' >> "$DOC"
```bash
#!/bin/bash
echo "Hello, World!"
```
EOF
    echo "Added Bash code"
    compile
}

_typrepl_output() {
    # Show code output in separate block
    cat << 'EOF' >> "$DOC"
#block(
  fill: gray.lighten(80%),
  inset: 8pt,
  radius: 2pt,
)[
  #text(font: "Fira Mono", size: 9pt)[
    Output goes here
  ]
]
EOF
    echo "Added output block"
    compile
}
