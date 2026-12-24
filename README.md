# Setup
My current development environment configuration.

![Screencast from 2024-08-10 16-37-32](https://github.com/user-attachments/assets/1ecb6a2c-2c16-41dd-8743-78f084180fc2)

-  [Fedora Linux](https://fedoraproject.org)

# Install

## macOS
Install [Homebrew](https://brew.sh), [Oh My Zsh](https://ohmyz.sh/#install) and [nvm](https://github.com/nvm-sh/nvm) first. `PROFILE=/dev/null` stops the nvm installer from editing `.zshrc`, which already loads it:

```sh
PROFILE=/dev/null bash -c 'curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash'
```

Then run the configure script. It installs the tools and node, and creates the symbolic links.

```sh
./configure
```

On a machine that is only used over SSH, skip the desktop apps (ghostty and fonts):

```sh
./configure --server
```

The tools are listed in `Brewfile` (every machine) and `Brewfile.desktop` (skipped by `--server`). Tools already installed outside Homebrew are kept. Existing config files are renamed to `<name>.backup-<timestamp>`. It is safe to run the script again.

To use Ghostty over SSH, send its terminfo to the server once:

```sh
infocmp -x xterm-ghostty | ssh user@server -- tic -x -
```

## Linux
The configure script only creates the symbolic links, so install the tools below first.

- [zsh](https://ohmyz.sh/#install)
- [nvim](https://github.com/neovim/neovim/blob/master/INSTALL.md)
- [ghostty](https://ghostty.org/docs/install/binary)
- [zellij](https://zellij.dev/documentation/installation)
- [ripgrep](https://github.com/BurntSushi/ripgrep)
- [fd](https://github.com/sharkdp/fd)
- [fzf](https://github.com/junegunn/fzf)
- [tree-sitter-cli](https://github.com/tree-sitter/tree-sitter/tree/master/crates/cli)
- [nvm](https://github.com/nvm-sh/nvm), then `nvm install --lts`

## Kubernetes tools
Some tools to help access and handle k8s environment.

- [kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux)
- [kubectx](https://github.com/ahmetb/kubectx)
- [k9s](https://k9scli.io)

# How to start 
Basic commands to start using the tools.

## nvim
The Lazy is being used to manage plugins and it will be installed automaticly. 

Install nvim plugins 
```
:Lazy install
```

Mason plugin is being used to manage the lsp servers configured in `lua/plugins/lsp.lua`.

Install lsp servers
```
:Mason
```

(Optional) Install a nerd font to have all icons supported.
