# Setup ZFS datasets

```sh
zfs create -o mountpoint=legacy -o quota=100G tank/apps/postgres
zfs create -o recordsize=32K -o compression=lz4 -o refquota=70G tank/apps/postgres/data
zfs create -o recordsize=32K -o compression=lz4 -o quota=15G tank/apps/postgres/wal
```

Other notes from [OpenZFS recommendations](https://openzfs.github.io/openzfs-docs/Performance%20and%20Tuning/Workload%20Tuning.html#postgresql)
- use `full_page_writes = off`
