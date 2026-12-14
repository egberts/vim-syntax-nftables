# vim-syntax-nftables

Color nftables files in [Vim](https://www.vim.org/) and
[Neovim](https://neovim.io/). nftables is the Linux firewall tool from the
Netfilter project. This plugin makes nftables code easier to read and helps you
spot mistakes fast.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Vim](https://img.shields.io/badge/Vim-8.1%2B-019833.svg)](https://www.vim.org/)
[![Neovim](https://img.shields.io/badge/Neovim-compatible-57A143.svg)](https://neovim.io/)

**See it in action:**

![vim-syntax-nftables highlighting an nftables configuration](doc/nftables.gif)

## Contents

- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Configuration](#configuration)
- [Color support](#color-support)
- [Troubleshooting](#troubleshooting)
- [Limitations](#limitations)
- [Development](#development)
- [Contributing](#contributing)
- [Changelog](#changelog)
- [License](#license)
- [Author](#author)
- [Credits](#credits)

## Features

- Colors nftables objects: tables, chains, rules, sets, maps, flowtables,
  counters, quotas, and verdicts.
- Colors addresses, ports, protocols, interfaces, expressions, and hooks.
- Covers the `ip`, `ip6`, `inet`, `arp`, `bridge`, and `netdev` families.
- Marks bad syntax in red.
- Works with light and dark themes.
- Gives clear color on 256-color and 24-bit terminals.
- Finds `*.nft` and `nftables*.conf` files for you.
- Sets indentation, comments, and line width for each file.
- Lets you log debug info and reload the syntax files with `<F12>`.

## Requirements

- Vim 8.1 or newer, or Neovim.
- `syntax on` and `filetype plugin indent on` in your config. Most Vim and
  Neovim setups turn these on by default.
- A terminal with 256 colors or more. Truecolor (24-bit color) is best.
- The `nft` program is only needed to run the project tests.

## Installation

### Plugin manager

Using [vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug 'https://gitlab.com/egberts/vim-syntax-nftables.git'
```

Using [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{ url = 'https://gitlab.com/egberts/vim-syntax-nftables.git' }
```

Using [packer.nvim](https://github.com/wbthomason/packer.nvim):

```lua
use 'https://gitlab.com/egberts/vim-syntax-nftables.git'
```

Using [Vundle](https://github.com/VundleVim/Vundle.vim):

```vim
Plugin 'https://gitlab.com/egberts/vim-syntax-nftables.git'
```

Then install the plugin with your plugin manager and restart Vim or Neovim.

### Vim packages

Vim:

```bash
git clone https://gitlab.com/egberts/vim-syntax-nftables.git \
  ~/.vim/pack/plugins/start/vim-syntax-nftables
```

Neovim:

```bash
git clone https://gitlab.com/egberts/vim-syntax-nftables.git \
  ~/.local/share/nvim/site/pack/plugins/start/vim-syntax-nftables
```

### Makefile

```bash
git clone https://gitlab.com/egberts/vim-syntax-nftables.git
cd vim-syntax-nftables
make install
```

This copies the plugin files into `~/.vim`. To remove most of them, run
`make uninstall`. If `make install` prints `@echo: not found`, you can ignore
it. The files still copy. For manual steps and more details, see
[INSTALL.md](INSTALL.md).

## Usage

Open an nftables file. The file type is picked for you when the name is:

- `*.nft`
- `nftables*.conf`, such as `/etc/nftables.conf`

If the file type is not set, run this in Vim:

```vim
:set filetype=nftables
```

The plugin sets four-space indents, `#` comments, and a line width of 99.
Press `<F12>` to reload the syntax files after you edit them.

## Configuration

Put these lines in your `vimrc` or `init.vim` before you open an nftables file.

Show more log messages:

```vim
let g:nft_debug = 1
```

The default is `4`, which is quiet. Lower numbers show more messages.

Turn the syntax off:

```vim
let g:nft_syntax_disabled = 1
```

## Color support

The syntax uses Vim's built-in color groups. It follows your light or dark
background setting. For the best color, turn on truecolor:

```vim
if has('termguicolors')
  set termguicolors
endif
```

Your terminal must also support truecolor. Set `$COLORTERM` to `truecolor`.
Use a 256-color `$TERM` such as `xterm-256color` or `xterm-direct`.

See [doc/COLORS.md](doc/COLORS.md) and
[doc/COLORSCHEME-tested.md](doc/COLORSCHEME-tested.md) for tested terminals
and color schemes.

## Troubleshooting

### No color appears

1. Check the file type:

   ```vim
   :set filetype?
   ```

   It should say `filetype=nftables`.

2. Turn syntax on:

   ```vim
   :syntax on
   ```

3. Check your terminal color count:

   ```bash
   tput colors
   ```

4. Set the file type by hand if the name is odd:

   ```vim
   :set filetype=nftables
   ```

### Report a color bug

Please include:

- A small `.nft` sample that shows the bug. You do not need to send your whole
  file. Hide private details such as real IP addresses.
- What you thought you would see.
- What you saw instead. A screenshot helps.
- Your Vim or Neovim version (`:version`), terminal, `$TERM`, and
  `$COLORTERM`.
- Any `:messages` output. You can set `g:nft_debug=1` to get more detail.

Open an issue at
<https://gitlab.com/egberts/vim-syntax-nftables/-/issues>.

## Limitations

- The syntax follows nftables 1.1.4. New words may not be colored until the
  grammar is updated.
- File type detection uses the file name only. The `#!...nft` script check is
  in `ftdetect/nftables.vim` but is turned off. Set the file type by hand for
  scripts that start with a `#!` line.
- Some patterns have length caps. Variable names stop at 64 characters, and
  time values stop at 11 characters. See [DESIGN.md](DESIGN.md) for more on the
  design.
- Vim limits how many groups a pattern can have. To work around this, IPv6
  patterns are split into several parts.
- The `g:nft_colorscheme` option is reserved for a future color scheme
  override. Its auto-command is off for now, so use your normal color scheme
  setting.

## Development

### Project layout

| Path | What it holds |
| --- | --- |
| `syntax/` | Main syntax file and smaller parts |
| `ftdetect/` | File type detection |
| `ftplugin/` | Per-file settings and the `<F12>` reload key |
| `indent/` | Indent rules |
| `autoload/` | Shared Vim script helpers |
| `after/` | Hooks that run after load |
| `doc/` | Docs and developer notes |
| `test/` | Test files and Make rules |

### Make targets

| Command | What it does |
| --- | --- |
| `make install` | Copy the files into `~/.vim` |
| `make uninstall` | Remove the installed files |
| `make test` | Check the test files with `nft -c` |
| `make check` | Run the test suite |
| `make lint` | Run `vint` on the main Vim files |
| `make highlight` | Run the color check (a placeholder for now) |
| `make help` | Show the available targets |

Some test targets use `sudo` and expect `nft` at a set path. Read the Makefiles
under `test/` before you run them. See [doc/TESTING.md](doc/TESTING.md) for
debug tips and [doc/developer-notes/](doc/developer-notes/) for more notes.

### Documentation

- [DESIGN.md](DESIGN.md) — design and grammar notes
- [doc/developer-notes/nftables.txt](doc/developer-notes/nftables.txt) — Vim help file
- [doc/TESTING.md](doc/TESTING.md) — test and debug steps
- [doc/COLORS.md](doc/COLORS.md) — terminal color setup
- [nftables railroad chart](doc/nftables-railroad-chart.xhtml.pdf) — PDF
  grammar chart

## Contributing

Help is welcome. Please:

1. Open an issue first for big changes, so we can talk about the plan.
2. Keep each pull request small. Add a small test case when you fix a syntax
   bug.
3. Run `make lint` and the tests that fit your change before you send it.
4. Update the docs and [ChangeLog](ChangeLog) when behavior changes.

Bugs and feature requests:
<https://gitlab.com/egberts/vim-syntax-nftables/-/issues>

## Changelog

See [ChangeLog](ChangeLog) for the full history.

## License

MIT License. See [LICENSE](LICENSE) for the full text.

## Author

Egbert S is the author and maintainer.

## Credits

- The [nftables](https://nftables.org/) project for the grammar and the
  `parser_bison.y` file used as a guide.
- All who sent patches and bug reports.
- Charles E. Campbell for the bundled Decho syntax files.
