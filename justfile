set default-list := true

alias direnv := make-direnv-file
alias rebuild := rebuild-server

host := `hostname -s`

# setup direnv
make-direnv-file:
    echo 'use flake' >> .envrc && direnv allow

# rebuild on remote server
rebuild-server:
    @if [ "{{host}}" = "curry" ]; then \
        echo "Running local deployment"; \
        sudo nixos-rebuild switch --flake .#curry; \
    else \
        echo "Running remote deployment"; \
        nixos-rebuild switch --flake .#curry --build-host root@curry --target-host root@curry; \
    fi
