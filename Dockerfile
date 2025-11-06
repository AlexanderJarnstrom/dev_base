FROM anatolelucet/neovim:latest-bookworm
COPY ./scripts /root
WORKDIR /root
RUN ./install_dependencies.sh
RUN ./install_lazyvim.sh
WORKDIR /usr/src/
ENTRYPOINT [ "nvim" ]
