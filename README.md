# how-toolkit

A lightweight, terminal-based personal documentation manager for macOS/Linux. This toolkit allows you to build your own "man pages" for frequently used commands, searchable via `fzf` and editable in `Vim`.

## Example Documentation Structure
Your cheat sheets are organized by category (folder). Here is an example of how your `$docs_dir` will look:

```text
~/.my-docs/
├── git/
│   ├── git-amend.txt        
│   ├── git-merge.txt  
|   ├── git-rebase.txt
|   └── git-delete-branch.txt
|   └── git-delete-branch.txt

├── docker/
│   ├── docker-prune.txt
|   ├── docker-compose.txt
|   ├── docker-exec.txt
│   └── docker-logs.txt      
└── macos/
    └── flush-dns.txt
└── python/
    └── venv-setup.txt
```

---

## Setup & Installation

### 1. Prerequisites
Ensure you have `fzf` installed:
```bash
brew install fzf
```

### 2. Set Environment Variables
Add your documentation path to your `~/.zshrc` (or `~/.bash_profile`):
```bash
export docs_dir="$HOME/.my-docs"
```

### 3. Add the Toolkit
Clone the script and source it in your shell:
```bash
git clone https://github.com ~/.how-toolkit
echo "source ~/.how-toolkit/bin/how.sh" >> ~/.zshrc
source ~/.zshrc
```

### 4. Enable Fast-Editing (Vim)
To use the "jump-to-bracket" feature in the templates, add this to your `~/.vimrc`:
```vim
" Press Ctrl+j to jump to the next [ ] and start typing
nnoremap <C-j> /\[<CR>cf]
inoremap <C-j> <Esc>/\[<CR>cf]
```

---

## Command Reference


| Command | Description |
| :--- | :--- |
| `how` | **Read**: Fuzzy search and view docs with a live preview window. |
| `how --help` | **Help**: Display usage guide for the toolkit. |
| `addhow` | **Create**: Pick a folder, name your file, and start from a template. |
| `edithow` | **Edit**: Search for an existing file and open it immediately in Vim. |
| `removehow` | **Delete**: Select a file and delete it (plus auto-removes empty folders). |

---

## The "addhow" Template
When you create a new document, the toolkit automatically injects this fill-in-the-blanks template:

```text
COMMAND:  [Enter Command Name]
SYNOPSIS: [Short description of what it does]

USAGE:
    $ [Example usage here]

FLAGS/DOCS:
    - [flag]: [description]
    - [flag]: [description]

NOTES:
    - [Additional tips or related commands]
```

---

## 📄 License
MIT License. Feel free to use and modify for your own workflow.
