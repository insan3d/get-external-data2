.PHONY: deps build publish clean

venv: .venv
.venv:
	uv venv --allow-existing --system-site-packages

deps: venv
	uv pip install -r pyproject.toml --extra dev

lint:
	uv run ruff check .

build:
	uv build

publish: build
	uv publish
	uv run --with get-external-data2 --no-project -- python -c "import get_external_data2"

clean:
	rm -rf .ruff_cache .venv dist *.egg-info uv.lock
	find . -type d ! -name . -name __pycache__ -exec rm -r {} +
