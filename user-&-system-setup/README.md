# System Setup Script (`setup.sh`)

This script automates the initial setup process for a new Linux system or environment. It performs system updates based on the detected Linux distribution, creates a new default administrative user, and configures the appropriate sudo privileges.

## Features

1. **Automatic Distribution Detection:** Identifies the Linux distribution (Debian, Fedora, Arch, or fallback) and runs the corresponding package manager to update the system.
2. **User Creation:** Automatically creates a new user named `admin` with a default password (`admin1234`).
3. **Privilege Configuration:** Grants the newly created `admin` user sudo privileges by copying existing setup rules.

## Prerequisites

- The script must be run with `sudo` or as the `root` user to perform system updates and user management tasks.
- A bash-compatible shell environment.

## Usage

1. Make the script executable:
   ```bash
   chmod +x setup.sh
   ```

2. Run the script with superuser privileges (if not already root):
   ```bash
   sudo ./setup.sh
   ```

## Script Breakdown

- **`execution_status()`**: A helper function that checks the exit status (`$?`) of the previously executed command, echoing whether the given step succeeded or failed.
- **`create_user()`**: Adds a new user (`admin`) utilizing the `useradd` command and assigns a default password (`admin1234`).
- **`privilages()`**: Configures sudo permissions for the new user by copying the existing sudoers configuration files and updating them via `sed`.
- **`main()`**: The entry point of the script. It updates and upgrades system packages utilizing `apt`, `dnf`, or `pacman` according to the detected distribution ID, and subsequently invokes `create_user` and `privilages`.

## Security Warnings & Limitations

- **Hardcoded Password:** The script sets a default password (`admin1234`). It is highly recommended to change this password securely immediately after the initial script execution.
- **Hardcoded User Replacement:** The `privilages()` function has a hardcoded replacement targeting `ec2-user`, which assumes an AWS EC2-like environment default. If the original primary user isn't `ec2-user`, this `sed` replacement step will not behave as intended and should be modified to match your base machine's default user.
