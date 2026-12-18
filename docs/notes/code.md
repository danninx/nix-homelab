Dataset:
```sh
zfs create \
  -o mountpoint=legacy \
  -o quota=300G \
  -o dnodesize=auto \
  tank/apps/code
```
