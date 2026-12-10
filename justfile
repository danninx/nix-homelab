set default-list := true

alias direnv := make-direnv-file
alias rebuild := rebuild-server

# setup direnv
make-direnv-file:
    echo 'use flake' >> .envrc && direnv allow

# rebuild on remote server
rebuild-server:
    nixos-rebuild switch --flake .#curry --build-host root@curry --target-host root@curry
