# Vim Basics

## What is Vim

- vim = Vi IMproved
    - vi = Visual Editor
- Modal editor — different actions depend on which mode you are working in

| Mode | Purpose | Command(s) |
|------|---------|------------|
| **Normal (Command) Mode** | Initial state when opening a file; allows the input of commands | `esc`                                            |
| **Insert Mode**           | Used to edit the file                                           | `i` / `Insert` from Normal mode                  |
| **Visual Mode**           | Allows highlighting and manipulation                            | `v` / `Ctrl+v` from Normal mode                  |
| **Replace Mode**          | Type over existing text                                         | `R` from Normal mode / `Insert` from Insert mode |

---

## History

- **1988:** Started as a port to the AmigaOS and Amiga family of computers as *Vi IMitation*, by Bram Moolenaar
- **1991:** Released publicly as Vi IMproved (vim)
- **1993:** Ported to Unix
- **1996:** Adds GUI support
- **1998:** Adds syntax highlighting
- **2006:** Adds spell checking and tabs

---

## Vim File Types

| File | Purpose |
|------|---------|
| `.viminfo`   | Stores command history, registers, and marks between sessions |
| `.vimrc`     | User configuration file                                       |
| `<name>.vim` | Plugin or script files                                        |
| `<file>.swp` | Swap file used for recovery                                   |

---

## Basic Operations

### Opening a File

| Command | Purpose |
|---------|---------|
| `vim <file>`                   | Open a file                                         |
| `vim +[num] <file>`            | Open on a specific line number                      |
| `vim +/<pattern> <file>`       | Open on the first match of a pattern                |
| `vim -b <file>`                | Open in binary mode; Pair with `:%!xxd` for Hexdump |
| `vim -d <file1> <file2>`       | Open in diff mode (up to 4 files)                   |
| `vim -i <viminfo> <file>`      | Specify a viminfo file (use NONE to skip)           |
| `vim -r/-L <file>`             | List swap files for recovery                        |
| `vim -r <file>.swp`            | Recover from a swap file                            |

---

### Operating in the Vim Environment

#### Auto Complete

- When typing a `:` command, press `Ctrl+d` to list matching commands
- Press `Tab` to cycle through matches

#### Changing Modes

| Key | Action |
|-----|--------|
| `i`   | Enter INSERT mode at cursor                 |
| `I`   | Enter INSERT mode at start of line          |
| `v`   | Enter VISUAL mode                           |
| `V`   | Enter VISUAL-LINE mode                      |
| `R`   | Enter REPLACE mode                          |
| `Esc` | Exit current mode and return to NORMAL mode |

#### Saving and Exiting

| Command | Action |
|---------|--------|
| `:w`        | Save                                    |
| `:w <name>` | Save as a new name                      |
| `:q`        | Quit                                    |
| `:wq`       | Save and quit                           |
| `:q!`       | Quit without saving (or from read-only) |

#### Copy and Paste from inside Vim to Outside Vim

1. Hold `Shift`
2. Highlight text with the mouse
3. Press `Ctrl+Shift+c` to copy
4. Paste with `Ctrl+v` or `Ctrl+Shift+v`

---

### Hotkeys (Normal Mode)

Many commands use `<Operator> <Motion>` behavior (e.g. `d` + `w` = delete word).
Prepend a `<number>` to repeat a motion that many times.

| Key / Command | Action |
|---------------|--------|
| `x` / `Del` | Delete character under cursor                         |
| `a`         | Shift cursor one space and enter INSERT mode          |
| `A`         | Jump to end of line and enter INSERT mode             |
| `o`         | New line below cursor, enter INSERT mode              |
| `O`         | New line above cursor, enter INSERT mode              |
| `d`         | Delete operator                                       |
| `dd`        | Delete entire line                                    |
| `u`         | Undo                                                  |
| `y`         | Yank (copy)                                           |
| `p`         | Put (paste after cursor, from yank or delete)         |
| `r<char>`   | Replace character under cursor with `<char>`          |
| `c`         | Change operator (like delete, but enters INSERT mode) |

| Motion | Purpose |
|--------|---------|
| `$` | From Cursor to End of Line        |
| `e` | From Cursor to End of Word        |
| `w` | From Cursor to Start of Next Word |



#### Cursor Location and File Status

| Key | Action |
|-----|--------|
| `Ctrl+g` | Show file name and status |
| `G`      | Jump to end of file       |
| `<#>G`   | Jump to line number `<#>` |
| `gg`     | Jump to start of file     |

---

### Indentation

1. Highlight the desired text (Visual mode)
2. Press `>` for one indent level, or `<#>`+`>` for multiple levels

---

### Background / Foreground

1. Save your work with `Esc` then `:w`
2. Press `Ctrl+z` to send vim to the background
3. Type `fg` in the terminal to bring vim back to the foreground

> **Note:** Do not type `vim` again to reopen your file — this will create swap/recovery conflicts.

---

### Search and Replace

| Command | Action |
|---------|--------|
| `/<phrase>`     | Search file for a phrase                 |
| `%`             | Jump to matching parenthesis/bracket     |
| `:s/old/new/`   | Replace first match on current line      |
| `:%s/old/new/g` | Replace all matches in file              |
| `:%s/old/new/c` | Replace with confirmation for each match |
| `:set ic`       | Ignore case in searches                  |
| `:set hls`      | Highlight all search matches             |
| `:set is`       | Highlight matches as you type            |

---

### External Commands and File Merging

| Command | Action |
|---------|--------|
| `:!<command>`   | Run an external shell command               |
| `:r <filename>` | Insert contents of a file below the cursor  |
| `:r !<command>` | Insert output of a command below the cursor |



---

### Help

```
:help
:help user-manual
:help `<command>`
```

---

## Try it yourself
***Try to do this without taking your hands off the keyboard***  

1. Theres a fox where a bunny should be.
2. What topic is covered under line 18?
    - Answer:
3. is the capital of New Mexico.
4. Theres some Albuquerque extra Santa Fe words in this line
5. There a missing word in this sentence: "is home to the Ballon Fiesta"
6. Run this command in your terminal: echo -e "I can copy and paste\n" > test.txt
7. ls from vim and show the output bellow:
8. I need help what does help do?
    - Answer:
9. Clean asd qwe up 7xf this meow world sentence
10. Organize My grocery list  
    2. Hamburger Patties  
    3. Buns  
    6. Tomatoes  
    4. Bacon  
    1. Peanut Butter  
    5. Jalepenos  


---


## Sources

- `vimtutor` (run from terminal)
- `man vim`
