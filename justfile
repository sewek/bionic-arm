set shell := ["bash", "-euo", "pipefail", "-c"]

# Default project paths for recipes below.
ai_project := "ai/cai"
tools_project := "tools/dqt"

default:
    @just --list

# Aggregate recipes. Extend as modules gain dedicated checks.
fmt:
    @just ai-fmt

lint:
    @just ai-lint

test:
    @just ai-test

ai-install:
    @python3 -m pip install -e "{{ai_project}}[dev]"

ai-fmt:
    @cd {{ai_project}} && python3 -m ruff format .

ai-lint:
    @cd {{ai_project}} && python3 -m ruff check .

ai-test:
    @cd {{ai_project}} && python3 -m pytest -q

tools-config:
    @cmake -S {{tools_project}} -B {{tools_project}}/build -DCMAKE_BUILD_TYPE=Debug

tools-build:
    @cmake --build {{tools_project}}/build --parallel

tools-run:
    @./{{tools_project}}/build/desktop_qt_placeholder

fw-build board="native_sim":
    @west build -b {{board}} firmware/zephyr/app -d firmware/build/{{board}}

fw-flash board="native_sim":
    @west flash -d firmware/build/{{board}}

hw-export:
    @echo "Placeholder: replace KiCad project path and export options for your hardware project."
    @echo "Example: kicad-cli pcb export gerbers hardware/rb/pcb/main.kicad_pcb --output hardware/exports/gerbers"
