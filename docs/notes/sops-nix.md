# Setup remote age key

Use `age-keygen` to create the remote key:
```sh
nix run nixpkgs#age -- age-keygen -o key.txt
```

Add the key to the `.sops.yaml` file:
```diff
 keys:
   - &admin_danninx CB8E8D7C8B002D0CC215CFA03210B8E84DE813C3
+  - &curry age1mw4xl7tyyfs6yk55kuxcvx2hqauh6awy6z4kjlqk8kpyhxm8h3gqrzk8ge
 creation_rules:
   - path_regex: secrets/[^/]+\.(yaml|json|env|ini)$
     key_groups:
     - pgp:
       - *admin_danninx
+      age:
+      - *curry
```

Copy the key to the remote server:
```sh
ssh root@curry `mkdir -p /var/lib/sops-nix`
scp key.txt root@curry:/var/lib/sops-nix/key.txt
```
