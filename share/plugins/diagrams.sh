#!/bin/bash
# Plugin: diagrams - Diagram helpers
# Requires: None (uses Typst's CeTZ or built-in)
# Commands: :diagram flow, :diagram tree, :diagram timeline

_typrepl_diagram_flow() {
    cat << 'EOF'
// Flowchart - requires CeTZ package
#import "@preview/cetz:0.2.0": *
#figure(
  {
    // Simple flow example
    align(center)[
      Start → Process → Decision → End
    ]
  },
  caption: [Flowchart],
)
EOF
    echo "Inserted flow diagram template"
}

_typrepl_diagram_tree() {
    cat << 'EOF'
// Tree structure
#figure(
  align(center)[
    == Root
    === Branch A
    ==== Leaf 1
    ==== Leaf 2
    === Branch B
    ==== Leaf 3
  ],
  caption: [Tree diagram],
)
EOF
    echo "Inserted tree diagram template"
}

_typrepl_diagram_timeline() {
    cat << 'EOF'
// Timeline
#figure(
  align(left)[
    *2020* - Project started
    
    *2021* - First release
    
    *2022* - Major update
    
    *2023* - Version 2.0
    
    *2024* - Current state
  ],
  caption: [Timeline],
)
EOF
    echo "Inserted timeline template"
}

_typrepl_diagram_mindmap() {
    cat << 'EOF'
// Mind map style
#align(center)[
  = Central Idea

  == Topic A
  - Subtopic A1
  - Subtopic A2

  == Topic B
  - Subtopic B1
  - Subtopic B2

  == Topic C
  - Subtopic C1
]
EOF
    echo "Inserted mindmap template"
}
