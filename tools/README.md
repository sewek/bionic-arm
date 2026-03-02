# tools

Desktop and support tools module.

## Project Structure

Each tool should live directly under `tools/` using a short folder name:
- `tools/<short-name>/`

If you replace it with a real Qt Widgets/QML app, keep the same path or update `justfile` and CI.

## `just` Commands

```bash
just tools-config
just tools-build
just tools-run
```
