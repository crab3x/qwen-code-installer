# GEMINI.md: Project Overview and Commands

## Project Overview

This project, `qwen-code`, is an open-source, terminal-based AI agent. It is a fork of `google/gemini-cli` adapted to work with Qwen-Coder models. The application is written in TypeScript and structured as a monorepo.

The core architecture consists of two main packages:
-   `packages/cli`: The user-facing frontend that runs in the terminal.
-   `packages/core`: The backend that processes requests, interacts with the AI model API, and manages a system of tools (also known as skills) to perform actions like file system operations and running shell commands.

The project also includes an installation script (`install.sh`) to deploy the application system-wide on Linux.

## Building and Running

### Prerequisites

-   Node.js (version 20 or higher)
-   npm

### Installation

To install project dependencies, run:
```bash
npm install
```

### Development

To build the project:
```bash
npm run build
```
or
```bash
make build
```

To run the CLI in development mode:
```bash
npm start
```
or
```bash
make start
```

### Testing

To run the test suite:
```bash
npm run test
```
or
```bash
make test
```
The tests are written using `vitest` and are located across the different packages and in the `integration-tests` directory.

### Linting and Formatting

The project uses ESLint for linting and Prettier for code formatting.

To lint the code:
```bash
npm run lint
```
or
```bash
make lint
```

To format the code:
```bash
npm run format
```
or
...
```bash
make format
```

## Development Conventions

-   **Monorepo:** The project is organized as a monorepo with multiple packages in the `packages/` directory.
-   **TypeScript:** The entire codebase is written in TypeScript.
-   **Testing:** `vitest` is the testing framework. Tests are crucial for verifying the functionality of the CLI and its various tools.
-   **Architecture:** A clear separation is maintained between the CLI frontend (`packages/cli`) and the core logic (`packages/core`). This modular design allows for extensibility.
-   **Contribution:** The `CONTRIBUTING.md` file (in `qwen-code/`) provides guidelines for contributing to the project. Pre-commit hooks are managed by `husky` to ensure code quality.
