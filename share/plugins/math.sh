#!/bin/bash
# Plugin: math - Math helpers
# Commands: :math <type>, :calc <expr>

_typrepl_math() {
    local type="$1"
    case "$type" in
        greek)
            cat << 'EOF'
Greek letters:
  $ alpha beta gamma delta epsilon zeta eta theta iota kappa lambda mu
  $ nu xi omicron pi rho sigma tau upsilon phi chi psi omega
  $ Alpha Beta Gamma Delta Epsilon Zeta Eta Theta Iota Kappa Lambda Mu
EOF
            ;;
        operators)
            cat << 'EOF'
Operators:
  $ sum prod integral partial dif nabla grad div curl
  $ union intersection subset supset in notin
  $ forall exists nexists
  $ arrow rarr larr harr
  $ approx equiv neq leq geq
EOF
            ;;
        matrix)
            cat << 'EOF'
#figure(
  $ mat(
    a_11, a_12, a_13;
    a_21, a_22, a_23;
    a_31, a_32, a_33;
  ) $,
  caption: [Matrix],
)
EOF
            ;;
        cases)
            cat << 'EOF'
$ f(x) = cases(
  1 & "if" x > 0,
  0 & "if" x = 0,
  -1 & "otherwise",
) $
EOF
            ;;
        align)
            cat << 'EOF'
$ "&" a &= b + c \
  "&"   &= d + e $
EOF
            ;;
        theorem)
            cat << 'EOF'
#let theorem(body) = block(
  fill: blue.lighten(90%),
  inset: 8pt,
  radius: 4pt,
  [
    *Theorem.* #body
  ],
)

#theorem[
  Statement of the theorem here.
]
EOF
            ;;
        proof)
            cat << 'EOF'
*Proof.* 
#h(1fr) $square$
EOF
            ;;
        *)
            echo "Math helpers: greek | operators | matrix | cases | align | theorem | proof"
            ;;
    esac
}

_typrepl_calc() {
    local expr="$*"
    if command -v qalc &>/dev/null; then
        local result=$(qalc "$expr" 2>/dev/null | tail -1)
        echo "Result: $result"
        echo "\$ $expr = $result \$" >> "$DOC"
        compile
    elif command -v bc &>/dev/null; then
        local result=$(echo "$expr" | bc -l 2>/dev/null)
        echo "Result: $result"
        echo "\$ $expr = $result \$" >> "$DOC"
        compile
    else
        echo "Install qalc or bc for calculations"
    fi
}
