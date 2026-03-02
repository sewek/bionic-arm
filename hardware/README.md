# hardware

Hardware module for CAD/EDA assets (for example KiCad), manufacturing exports, and reusable libraries.

## Project Structure

Each hardware effort should live directly under `hardware/` using a short folder name:

- `hardware/<short-name>/` - schematics, PCB files, and project-specific docs
- `hardware/libraries/` - shared symbols/footprints (optional)
- `hardware/exports/` - generated outputs (Gerbers, drill files, BOM, pick-and-place)

## `just` Integration

From repository root:

```bash
just hw-export
```

`hw-export` is a placeholder recipe for `kicad-cli`; adapt project path and export parameters.
