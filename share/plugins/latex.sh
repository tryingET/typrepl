#!/bin/bash
# Plugin: latex - LaTeX compatibility helpers
# Commands: :latex <expr>, :env <name>, :symbol <name>

_typrepl_latex() {
    local expr="$1"
    
    # Common LaTeX to Typst translations
    declare -A latex_map=(
        ["\\frac"]="\\"
        ["\\sqrt"]="sqrt"
        ["\\sum"]="sum"
        ["\\int"]="integral"
        ["\\prod"]="product"
        ["\\lim"]="lim"
        ["\\infty"]="infinity"
        ["\\alpha"]="alpha"
        ["\\beta"]="beta"
        ["\\gamma"]="gamma"
        ["\\delta"]="delta"
        ["\\epsilon"]="epsilon"
        ["\\theta"]="theta"
        ["\\lambda"]="lambda"
        ["\\mu"]="mu"
        ["\\pi"]="pi"
        ["\\sigma"]="sigma"
        ["\\phi"]="phi"
        ["\\omega"]="omega"
        ["\\partial"]="partial"
        ["\\nabla"]="nabla"
        ["\\cdot"]="dot"
        ["\\times"]="times"
        ["\\div"]="div"
        ["\\pm"]="+-"
        ["\\leq"]="<="
        ["\\geq"]=">="
        ["\\neq"]="!="
        ["\\approx"]="approx"
        ["\\equiv"]="equiv"
        ["\\in"]="in"
        ["\\notin"]="notin"
        ["\\subset"]="subset"
        ["\\supset"]="supset"
        ["\\cup"]="union"
        ["\\cap"]="intersection"
        ["\\forall"]="forall"
        ["\\exists"]="exists"
        ["\\rightarrow"]="->"
        ["\\leftarrow"]="<-"
        ["\\leftrightarrow"]="<->"
        ["\\Rightarrow "]="=>"
        ["\\Leftarrow"]="<="
        ["\\iff"]="<=>"
        ["\\vec"]="vec"
        ["\\hat"]="hat"
        ["\\bar"]="overline"
        ["\\tilde"]="tilde"
        ["\\dot"]="dot"
        ["\\ddot"]="ddot"
        ["\\text"]="\"...\""
        ["\\mathbf"]="bold"
        ["\\mathit"]="italic"
        ["\\mathrm"]="upright"
    )
    
    local result="$expr"
    for latex in "${!latex_map[@]}"; do
        result="${result//$latex/${latex_map[$latex]}}"
    done
    
    # Handle subscripts and superscripts
    result="${result//_/__}"  # Escape existing
    result="${result//\\_/_}"
    result="${result//^/^^}"
    
    echo "Typst equivalent: \$ $result \$"
    echo ""
    read -p "Insert? [y/N] " c
    [[ "$c" =~ ^[yY] ]] && echo "\$ $result \$" >> "$DOC" && compile
}

_typrepl_env() {
    local name="$1"
    
    case "$name" in
        align|eqnarray)
            cat << 'EOF'
$ "&" x &= y \
  "&"   &= z $
EOF
            ;;
        matrix)
            cat << 'EOF'
$ mat(
  a, b;
  c, d;
) $
EOF
            ;;
        cases)
            cat << 'EOF'
$ f(x) = cases(
  1 & "if" x > 0,
  0 & "otherwise",
) $
EOF
            ;;
        itemize)
            cat << 'EOF'
- Item 1
- Item 2
- Item 3
EOF
            ;;
        enumerate)
            cat << 'EOF'
+ First
+ Second
+ Third
EOF
            ;;
        description)
            cat << 'EOF'
/ Term 1: Definition 1
/ Term 2: Definition 2
EOF
            ;;
        figure)
            cat << 'EOF'
#figure(
  image("image.png"),
  caption: [Caption],
) <fig:label>
EOF
            ;;
        table)
            cat << 'EOF'
#table(
  columns: 3,
  [A], [B], [C],
  [1], [2], [3],
)
EOF
            ;;
        abstract)
            cat << 'EOF'
#abstract[
  Your abstract text here.
]
EOF
            ;;
        theorem)
            cat << 'EOF'
#let theorem(body) = block[
  *Theorem.* #body
]
#theorem[Statement here.]
EOF
            ;;
        proof)
            cat << 'EOF'
*Proof.* 
#h(1fr) $square$
EOF
            ;;
        quotation)
            cat << 'EOF'
#quote[
  "Quote text"
  --- Author
]
EOF
            ;;
        *)
            echo "Environments: align matrix cases itemize enumerate description figure table abstract theorem proof quotation"
            ;;
    esac
}

_typrepl_symbol() {
    local name="$1"
    
    declare -A symbols=(
        ["alpha"]="α"
        ["beta"]="β"
        ["gamma"]="γ"
        ["delta"]="δ"
        ["epsilon"]="ε"
        ["theta"]="θ"
        ["lambda"]="λ"
        ["mu"]="μ"
        ["pi"]="π"
        ["sigma"]="σ"
        ["phi"]="φ"
        ["omega"]="ω"
        ["infty"]="∞"
        ["partial"]="∂"
        ["nabla"]="∇"
        ["sum"]="∑"
        ["prod"]="∏"
        ["int"]="∫"
        ["approx"]="≈"
        ["equiv"]="≡"
        ["neq"]="≠"
        ["leq"]="≤"
        ["geq"]="≥"
        ["in"]="∈"
        ["notin"]="∉"
        ["subset"]="⊂"
        ["supset"]="⊃"
        ["union"]="∪"
        ["intersection"]="∩"
        ["forall"]="∀"
        ["exists"]="∃"
        ["rightarrow"]="→"
        ["leftarrow"]="←"
        ["leftrightarrow"]="↔"
    )
    
    if [ -n "${symbols[$name]}" ]; then
        echo "${symbols[$name]} = \$$name\$"
    else
        echo "Symbols: alpha beta gamma delta epsilon theta lambda mu pi sigma phi omega"
        echo "         infty partial nabla sum prod int approx equiv neq leq geq"
        echo "         in notin subset supset union intersection forall exists"
        echo "         rightarrow leftarrowleftrightarrow"
    fi
}
