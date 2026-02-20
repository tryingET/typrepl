#!/bin/bash
# Plugin: tables - Enhanced table tools
# Commands: :table csv <file>, :table grid <rows> <cols>, :table data

_typrepl_table_csv() {
    local file="$1"
    if [ ! -f "$file" ]; then
        echo "File not found: $file"
        return 1
    fi
    
    local cols=$(head -1 "$file" | tr ',' '\n' | wc -l)
    local rows=$(wc -l < "$file")
    
    echo "#figure("
    echo "  table("
    echo "    columns: $cols,"
    echo "    align: center,"
    
    # Header
    head -1 "$file" | sed 's/,/], [/g' | sed 's/^/    [[/;s/$/]],/'
    
    # Data rows
    tail -n +2 "$file" | sed 's/,/], [/g' | sed 's/^/    [[/;s/$/],/'
    
    echo "  ),"
    echo "  caption: [Table from $file],"
    echo ")"
    
    echo "Inserted table from $file ($rows rows × $cols cols)"
}

_typrepl_table_grid() {
    local rows="${1:-3}"
    local cols="${2:-3}"
    
    echo "#table("
    echo "  columns: $cols,"
    echo "  stroke: none,"
    echo "  gutter: 5pt,"
    
    for ((r=1; r<=rows; r++)); do
        for ((c=1; c<=cols; c++)); do
            printf "  [R${r}C${c}]"
            [ $c -lt $cols ] && echo "," || echo ""
        done
    done
    
    echo ")"
    
    echo "Inserted $rows × $cols grid"
}

_typrepl_table_data() {
    echo "#let data = (
  (name: \"Alice\", age: 30, city: \"NYC\"),
  (name: \"Bob\", age: 25, city: \"LA\"),
)

#table(
  columns: 3,
  [*Name*], [*Age*], [*City*],
  ..data.map(r => (r.name, r.age, r.city)).flatten(),
)"
    echo "Inserted data-driven table example"
}
