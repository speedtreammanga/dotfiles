alias ls='ls -alh --color'
alias fzfv='fzf | xargs[0] vim'
alias cpwd='pwd | pbcopy'
ccat() { cat "$1" | pbcopy; }

###### shortcut functions for cht.sh ######
# Main cht.sh function with smart features
cht() {
    local query="$*"
    local url="cht.sh"
    
    # If no arguments, show help
    if [[ -z "$query" ]]; then
        curl "$url/:help"
        return
    fi
    
    # Replace spaces with + for the query
    query="${query// /+}"
    
    # Use less for pagination with colors preserved
    # -R: interpret ANSI colors
    # -F: quit if one screen
    # -X: don't clear screen on exit
    curl -s "$url/$query" | less -RFX
}

# Quick language-specific shortcuts
chtpy() { cht python "$@"; }
chtjs() { cht javascript "$@"; }
chtgo() { cht go "$@"; }
chtrs() { cht rust "$@"; }
chtsh() { cht bash "$@"; }

# Search with stealth mode (no comments, just code)
chts() {
    local query="$*"
    query="${query// /+}"
    curl -s "cht.sh/$query?Q" | less -RFX
}

# List available cheat sheets for a language
chtls() {
    local lang="${1:-}"
    if [[ -z "$lang" ]]; then
        curl "cht.sh/:list"
    else
        curl "cht.sh/$lang/:list"
    fi
}

# Copy result directly to clipboard (macOS)
# For Linux, replace 'pbcopy' with 'xclip -selection clipboard'
chtc() {
    local query="$*"
    query="${query// /+}"
    curl -s "cht.sh/$query?Q" | pbcopy
    echo "✓ Copied to clipboard"
}

# Interactive mode - search and preview
chti() {
    local lang="${1:-python}"
    local topic
    
    # Show available topics
    echo "Available topics for $lang:"
    curl -s "cht.sh/$lang/:list" | head -20
    echo -e "\n---\nEnter topic (or topic+subtopic):"
    read -r topic
    
    if [[ -n "$topic" ]]; then
        cht "$lang/$topic"
    fi
}

# Example usage:
# cht python list comprehension
# chtpy decorators
# chts python lambda        # stealth mode (code only)
# chtls python              # list python topics
# chtc python list comp     # copy to clipboard
# chti                      # interactive mode

