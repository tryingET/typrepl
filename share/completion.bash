# Typst REPL Completion
_typrepl_complete() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    local prev="${COMP_WORDS[COMP_CWORD-1]}"
    
    local commands="help quit tutorial projects new open close show clear check compile format analyze template snip snips snipsave snap snapshots restore session git bib export text pdf draft server unserver multi save load autosave theme plugin setup update version reset goto section sections context find replace undo redo yank put ai"
    
    # Add colon prefix
    commands=$(echo "$commands" | sed 's/\([^ ]\+\)/:\1/g')
    
    # Complete based on previous word
    case "$prev" in
        :template)
            COMPREPLY=($(compgen -W "empty paper thesis letter slides" -- "$cur"))
            return
            ;;
        :theme)
            COMPREPLY=($(compgen -W "default dark ocean minimal" -- "$cur"))
            return
            ;;
        :open|:new|:close|:delete)
            local projects=$(ls ~/.config/typrepl/projects/ 2>/dev/null)
            COMPREPLY=($(compgen -W "$projects" -- "$cur"))
            return
            ;;
        :export)
            COMPREPLY=($(compgen -W "pdf svg png" -- "$cur"))
            return
            ;;
        :session)
            COMPREPLY=($(compgen -W "save load list" -- "$cur"))
            return
            ;;
        :git)
            COMPREPLY=($(compgen -W "init commit log diff restore status" -- "$cur"))
            return
            ;;
        :bib)
            COMPREPLY=($(compgen -W "add list search" -- "$cur"))
            return
            ;;
        :snip|:plugin|:restore|:session\ load)
            # Snippets
            local snippets=$(ls ~/.config/typrepl/snippets/*.typ 2>/dev/null | xargs -n1 basename | sed 's/.typ$//')
            # Plugins
            local plugins=$(ls ~/.config/typrepl/plugins/*.sh 2>/dev/null | xargs -n1 basename | sed 's/.sh$//')
            COMPREPLY=($(compgen -W "$snippets $plugins" -- "$cur"))
            return
            ;;
    esac
    
    COMPREPLY=($(compgen -W "$commands" -- "$cur"))
}

complete -F _typrepl_complete typrepl
