# Qwen Code Package Installer

This repository provides a convenient way to install the Qwen code package on Linux and Windows systems. It includes installation scripts (`install.sh`, `install_win.ps1`) and wrapper scripts (`qwen`, `qwen.cmd`) to make the application globally accessible.

## Project Structure

- `install.sh`: Linux installation script that automates the deployment.
- `uninstall.sh`: Linux uninstall script that removes the install directory and symlink.
- `install_win.ps1`: Windows PowerShell installation script.
- `uninstall_win.ps1`: Windows PowerShell uninstall script.
- `qwen`: Linux wrapper script that executes the bundled CLI.
- `qwen.cmd`: Windows wrapper script that executes the bundled CLI.
- `qwen-code/`: This directory contains the source code for the Qwen application, cloned from `https://github.com/QwenLM/qwen-code.git`.

## Prerequisites

Before installation, ensure you have the following installed on your system:

- **Git:** For cloning the Qwen code repository.
- **Node.js & npm:** The Qwen application is built with Node.js. `npm` is required to install its dependencies.

## Setup - Preparing the Qwen Code

1.  **Clone the Qwen Code Repository:**
    Navigate to this installer's directory and clone the `qwen-code` repository at the same level as `install.sh` and the `qwen` wrapper script:

    ```bash
    git clone https://github.com/QwenLM/qwen-code.git qwen-code
    ```

2.  **Install Node.js Dependencies:**
    Navigate into the newly cloned `qwen-code` directory and install its dependencies:

    ```bash
    cd qwen-code
    npm install
    cd .. # Go back to the installer directory
    ```

    Ensure that the `qwen-code` directory is now present alongside `install.sh` and `qwen`, and that dependencies are installed for offline use.

## Linux Installation

The `install.sh` script automates the deployment of the Qwen application. It will:

- Create the installation directory `/opt/qwen-app`.
- Copy the `qwen-code` source and the `qwen` wrapper script into the installation directory.
- Set appropriate permissions.
- Create a symbolic link in `/usr/local/bin/qwen`, making the `qwen` command globally available.

To run the installer:

```bash
sudo ./install.sh
```

**Note:** This script requires `sudo` privileges to modify system directories.

## Linux Usage

After successful installation, you should be able to run the `qwen` command from any terminal:

```bash
qwen --version
# Or simply
qwen
```

## Linux Verification

To verify that the installation was successful, you can run the command specified in the installer:

```bash
qwen --version
```

## Windows Installation

Run the PowerShell installer from the repository directory:

```powershell
powershell -ExecutionPolicy Bypass -File .\install_win.ps1
```

Optional environment variables:

- `QWEN_INSTALL_DIR` (default: `C:\qwen-app`)
- `QWEN_BIN_DIR` (if set, installs `qwen.cmd` into this PATH directory)

Example:

```powershell
$env:QWEN_BIN_DIR = 'C:\Windows\System32'
powershell -ExecutionPolicy Bypass -File .\install_win.ps1
```

## Windows Usage

```powershell
qwen --version
```

## Uninstall

Linux:

```bash
sudo ./uninstall.sh
```

Windows:

```powershell
powershell -ExecutionPolicy Bypass -File .\uninstall_win.ps1
```
