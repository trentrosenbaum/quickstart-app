# Quickstart App

A Python application quickstart template.

## Prerequisites

- [pyenv](https://github.com/pyenv/pyenv) - Python version management
- [uv](https://github.com/astral-sh/uv) - Fast Python package installer
- Docker (optional)

## Setup

```bash
# Install Python version (if not already installed)
pyenv install 3.12

# Create virtual environment and install dependencies
uv venv
source .venv/bin/activate
uv pip install -e ".[dev]"
```

## Usage

```bash
# Run the application
quickstart-app

# Or run directly
python -m quickstart_app.main
```

## Development

### Run Tests

```bash
pytest
```

### Run Tests with Coverage

```bash
pytest --cov=quickstart_app --cov-report=html
```

### Lint Code

```bash
ruff check src tests
ruff format src tests
```

## Docker

### Build Image

```bash
docker build -t quickstart-app .
```

### Run Container

```bash
docker run --rm quickstart-app
```
