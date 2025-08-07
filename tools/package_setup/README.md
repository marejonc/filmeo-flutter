# Package Setup MCP Server

A FastAPI-based Model Context Protocol (MCP) server for package setup tasks.

## Setup

This project uses [uv](https://docs.astral.sh/uv/) for Python package management.

### Prerequisites

Install uv if you haven't already:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

### Installation

1. Install dependencies:
   ```bash
   uv sync
   ```

2. Run the server:
   ```bash
   uv run python main.py
   ```

   Or alternatively:
   ```bash
   uv run uvicorn main:app --host 0.0.0.0 --port 8000
   ```

## Development

The server is configured as an MCP server and can be used with compatible MCP clients.

### Adding Dependencies

To add new dependencies:

```bash
uv add <package-name>
```

### Development Dependencies

To add development dependencies:

```bash
uv add --dev <package-name>
```
