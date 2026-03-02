# firmware

Firmware module prepared for Zephyr (placeholder only, no SDK/toolchain installation included).

## Example west bootstrap

After installing the Zephyr SDK/tooling:

```bash
west init -l .
west update
west zephyr-export
```

## `just` Commands

```bash
just fw-build board=native_sim
just fw-flash board=native_sim
```

Adjust board and output directory in `justfile` as needed.
