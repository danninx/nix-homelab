# [SERVER]: ZFS Dataset Setup
```sh
zfs create -o mountpoint=legacy \
    -o atime=off \
    -o xattr=sa \
    tank/garage

zfs create -o recordsize=16K \
    -o compression=lz4 \
    -o primarycache=all \
    -o logbias=latency \
    tank/garage/meta

zfs create -o recordsize=1M \
  -o compression=off \
  -o primarycache=metadata \
  -o logbias=throughput \
  tank/garage/data

zfs set quota=350G tank/garage
zfs set reservation=15G tank/garage/meta
```

# [SERVER]: Setup the layout and homelab key
```sh
garage layout assign -z lab -c 335G <id> && garage layout apply --version 1
garage key create homelab
garage key allow --create-bucket homelab
```

# [LOCAL]: Setup remote key with aws-cli
```TOML
# ~/.aws/credentials
[homelab]
aws_access_key_id = GK...
aws_secret_access_key = ...

# ~/.aws/config
[profile homelab]
region = garage
endpoint_url = https://s3.lab.dfajardo.dev
s3 = 
    addressing_style = path
```
