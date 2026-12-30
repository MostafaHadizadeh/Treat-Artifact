# Comparison

In this repo, you can find the ported version of Leap’s majority-based prefetching algorithm with the VMA patch.

| Setting | Value |
|---|---|
| Kernel config | `CONFIG_SWAP_LEAP_RA=y` |
| `/sys/kernel/mm/swap/leap_ra_enabled` | `true` |
| `/sys/kernel/mm/swap/vma_ra_enabled` | `true` (default) |
