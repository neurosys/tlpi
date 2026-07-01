FROM ubuntu:26.04

ENV TZ=Europe/Bucharest DEBIAN_FRONTEND=noninteractive

RUN apt update
RUN yes | unminimize
RUN apt install -y tzdata net-tools 
RUN apt install -y sudo hostname passwd
RUN apt install -y binutils moreutils diffutils
RUN apt install -y gcc g++ gdb clang python3
RUN apt install -y universal-ctags cscope clangd
RUN apt install -y build-essential pkg-config autoconf automake bison flex
RUN apt install -y make cmake
RUN apt install -y git tig
RUN apt install -y mc ranger atool highlight
RUN apt install -y zsh
RUN apt install -y vim screen
RUN apt install -y direnv fzf stow bvi strace nmap ncdu
RUN apt install -y htop
RUN apt install -y curl wget 
RUN apt install -y manpages

RUN useradd -s /usr/bin/zsh -U -m neurosys

# Add user to the sudoers group and don't require a password
RUN echo 'neurosys  ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

USER neurosys

RUN cd ~/ && git clone https://github.com/neurosys/Confs .myconfig
RUN cd ~/.myconfig && git submodule update --init
RUN cd ~/ && git clone https://github.com/neurosys/Scripts .bin
RUN cd ~/ && git clone https://github.com/neurosys/.vim

RUN cd ~/ && ln -s ~/.vim/new_vimrc ~/.vimrc
RUN bash -c "(cd ~/.myconfig && ./install.sh)"

RUN echo insecure >> ~/.curlrc
RUN curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh > ~/homebrew-install.sh
RUN bash -c "chmod +x ~/homebrew-install.sh"
RUN bash -c "HOMEBREW_CURLRC=1 NONINTERACTIVE=1 ~/homebrew-install.sh"
RUN echo "PATH=/home/linuxbrew/.linuxbrew/bin:$PATH" >> ~/.local_aliases

ENV PATH=/home/linuxbrew/.linuxbrew/bin:$PATH

RUN bash -c "HOMEBREW_CURLRC=1 brew install -y lf yazi delta btop eza dysk bat tmux yq jq tldr neovim lazygit gitui uv"

WORKDIR /home/neurosys

ENTRYPOINT ["/usr/bin/bash"]

CMD ["/usr/bin/zsh"]
