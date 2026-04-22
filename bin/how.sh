#!/usr/bin/env bash

# Default directory if not set by the user
export docs_dir="${docs_dir:-$HOME/.my-docs}"

how() {
    # 1. Check for --help flag
    if [[ "$1" == "--help" ]]; then
        echo -e "\033[1;32mPERSONAL CHEAT SHEET SYSTEM\033[0m"
        echo -e "\033[1;34mUsage:\033[0m"
        echo "  how         : Search and view your documentation (fzf)"
        echo "  addhow      : Create a new doc from a template"
        echo "  edithow     : Select an existing doc to edit in Vim"
        echo "  removehow   : Select a doc to permanently delete"
        echo ""
        echo -e "\033[1;34mDocs Directory:\033[0m $docs_dir"
        return 0
    fi

    # 2. Existing logic for 'how'
    if [[ -z "$docs_dir" || ! -d "$docs_dir" ]]; then
        echo "Error: \$docs_dir is not set or doesn't exist."
        return 1
    fi

    local selected=$(find "$docs_dir" -type f -name "*.txt" | sed "s|$docs_dir/||" | fzf \
        --header "Search: [dir/filename.txt] (Type 'how --help' for options)" \
        --preview "cat $docs_dir/{}" \
        --preview-window=right:60%)

    if [[ -n "$selected" ]]; then
        clear
        echo -e "\033[1;34m--- Documentation for: $selected ---\033[0m"
        cat "$docs_dir/$selected"
        echo -e "\n\033[1;34m------------------------------------\033[0m"
    fi
}


addhow() {
    if [[ -z "$docs_dir" || ! -d "$docs_dir" ]]; then
        echo "Error: \$docs_dir is not set or doesn't exist."
        return 1
    fi

    # 1. Select or Create Category
    local folders=$(ls -d "$docs_dir"/*/ 2>/dev/null | xargs -n 1 basename)
    local category=$(echo -e "$folders\n[CREATE NEW]" | fzf --header "Select Category")

    if [[ "$category" == "[CREATE NEW]" ]]; then
        read "category?Enter new category name: "
    elif [[ -z "$category" ]]; then
        return 0
    fi

    # 2. Get Filename
    read "filename?Enter filename: "
    [[ -z "$filename" ]] && return 1
    [[ "$filename" != *.txt ]] && filename="${filename}.txt"

    local target_path="$docs_dir/$category/$filename"

    # 3. Confirmation UI
    clear
    echo -e "\033[1;32mPREPARING DOCUMENTATION:\033[0m"
    echo -e "\033[1;34mFolder:\033[0m   $category"
    echo -e "\033[1;34mFile:\033[0m     $filename"
    echo -e "\033[1;34mPath:\033[0m     $target_path"
    echo "------------------------------------"

    # 4. Create Template if file is new
    if [[ ! -f "$target_path" ]]; then
        mkdir -p "$docs_dir/$category"
        cat <<EOF > "$target_path"
        COMMAND:  [Enter Command Name]
        SYNOPSIS: [Short description of what it does]

        USAGE:
            $ [Example usage here]

        FLAGS/DOCS:
            - [flag]: [description]
            - [flag]: [description]

        NOTES:
            - [Any additional tips]
EOF
    fi

    # 5. Open Vim at the first line to start editing
    vim +1 "$target_path"
    # Opens vim and immediately executes the search for the first bracket
	vim -c "/\[" -c "normal! cf]" "$target_path"
}

edithow() {
    if [[ -z "$docs_dir" || ! -d "$docs_dir" ]]; then
        echo "Error: \$docs_dir is not set or doesn't exist."
        return 1
    fi

    # 1. Use fzf to find the file (same logic as 'how')
    local selected=$(find "$docs_dir" -type f -name "*.txt" | sed "s|$docs_dir/||" | fzf \
        --header "Select file to EDIT" \
        --preview "cat $docs_dir/{}" \
        --preview-window=right:60%)

    # 2. If a file was selected, open it in Vim
    if [[ -n "$selected" ]]; then
        local target_path="$docs_dir/$selected"
        
        echo -e "\033[1;33mOpening for edit:\033[0m $selected"
        vim "$target_path"
        
        echo -e "\033[1;32mChanges saved to $selected\033[0m"
    fi
}
removehow() {
    if [[ -z "$docs_dir" || ! -d "$docs_dir" ]]; then
        echo "Error: \$docs_dir is not set or doesn't exist."
        return 1
    fi

    # 1. Select the file to remove
    local selected=$(find "$docs_dir" -type f -name "*.txt" | sed "s|$docs_dir/||" | fzf \
        --header "Select file to DELETE (Permanent)" \
        --preview "cat $docs_dir/{}" \
        --preview-window=right:60%)

    # 2. Confirm and Delete
    if [[ -n "$selected" ]]; then
        local target_path="$docs_dir/$selected"
        
        echo -ne "\033[1;31mAre you sure you want to delete $selected? (y/n): \033[0m"
        read -k 1 confirm
        echo # move to new line

        if [[ "$confirm" == [yY] ]]; then
            rm "$target_path"
            echo -e "\033[1;32mDeleted: $selected\033[0m"
            
            # Optional: Remove the folder if it's now empty
            local folder=$(dirname "$target_path")
            if [ -z "$(ls -A "$folder")" ]; then
                rmdir "$folder"
                echo "Category folder was empty and has been removed."
            fi
        else
            echo "Deletion cancelled."
        fi
    fi
}
