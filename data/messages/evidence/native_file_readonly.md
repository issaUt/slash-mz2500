# Native FILE read-only status

Source snapshot verified 2026-12-07; no helper source was modified.

- file_host.h: NotWritable=18
- storage.cpp: require(writable_,NotWritable)
- file_host.h SHA256: 4dae86ba3e9d9ad67f6e45225d1a1704522e8dcaf725b9b2e7f57ace40850879
- storage.cpp SHA256: 0e8e0ad8f00110a4783c5125f48cfad437f6e760c9eb7169919e399dd08da2d8

The FILE RPC frontend places the 8-bit native status in L and sets H to 97h.
18 decimal is 12h, so NotWritable becomes 9712h.
Denied (6) is a separate status; do not suggest drvfile -w for every access error.
