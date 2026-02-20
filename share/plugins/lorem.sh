#!/bin/bash
# Plugin: lorem - Lorem ipsum generator
# Adds: :lorem [words]

_lorem_words="Lorem ipsum dolor sit amet consectetur adipiscing elit sed do eiusmod tempor incididunt ut labore et dolore magna aliqua Ut enim ad minim veniam quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur Excepteur sint occaecat cupidatat non proident sunt in culpa qui officia deserunt mollit anim id est laborum"

_typrepl_lorem() {
    local count="${1:-50}"
    echo "#lorem($count)"
    cecho success "Generated $count words of lorem ipsum"
}
