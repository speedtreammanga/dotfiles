#!/bin/bash

# getdotfiles.sh - Pull dotfiles from public git repository
# Repository: https://github.com/speedtreammanga/dotfiles

REPO_URL="https://github.com/speedtreammanga/dotfiles"
TEMP_DIR="/tmp/dotfiles-$$"

# List of files to download (editable)
FILES_TO_DOWNLOAD=(
    ".tmux.conf"
    ".vimrc"
    ".zshrc"
)

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to backup existing file
backup_file() {
    local file="$HOME/$1"
    if [ -f "$file" ]; then
        local backup_file="${file}.bak"
        print_warning "Backing up existing $1 to $(basename "$backup_file")"
        mv "$file" "$backup_file"
        return 0
    fi
    return 1
}

# Function to download file from repository
download_file() {
    local file="$1"
    local url="${REPO_URL}/raw/main/$file"
    local target="$HOME/$file"
    
    print_status "Downloading $file..."
    
    if curl -fsSL "$url" -o "$target"; then
        print_status "Successfully downloaded $file to $target"
        return 0
    else
        print_error "Failed to download $file from $url"
        return 1
    fi
}

# Main execution
main() {
    print_status "Starting dotfiles download from $REPO_URL"
    
    # Create temporary directory
    mkdir -p "$TEMP_DIR"
    
    # Counter for successful downloads
    success_count=0
    total_count=${#FILES_TO_DOWNLOAD[@]}
    
    # Process each file
    for file in "${FILES_TO_DOWNLOAD[@]}"; do
        echo ""
        print_status "Processing $file..."
        
        # Backup existing file if it exists
        backup_file "$file"
        
        # Download the file
        if download_file "$file"; then
            ((success_count++))
        fi
    done
    
    # Cleanup
    rm -rf "$TEMP_DIR"
    
    # Summary
    echo ""
    print_status "Download completed: $success_count/$total_count files processed successfully"
    
    if [ $success_count -eq $total_count ]; then
        print_status "All dotfiles have been successfully installed!"
        exit 0
    else
        print_warning "Some files could not be downloaded. Please check the errors above."
        exit 1
    fi
}

# Run main function
main "$@"