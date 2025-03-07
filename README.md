# GNU/Linux Environment and Scripting with Docker

## Overview
This repository provides a structured environment for working with Docker-based development setups, Bash scripting, and basic data analysis using command-line tools. The exercises focus on:

- Installing and configuring Docker containers
- Creating Bash scripts to retrieve system information
- Understanding relative/absolute paths
- Processing datasets (CSV files) with command-line utilities like `cut`, `sort`, and `uniq`
- Utilizing advanced Bash arrays for statistical calculations

By completing these exercises, users will gain practical skills in automation, data manipulation, and environment setup within a GNU/Linux system.

## 1. Running the Docker Container

This section covers setting up and running a Docker container to ensure a consistent development environment.

### Steps:

1. **Install Docker Desktop** on your machine.
2. **Pull the required Docker image** using the following command:
   ```sh
   docker pull registry.gitlab.com/uoc/eimt/datascience/gcda/prog-script/docker-environment:2024-2
   ```
3. **Run the Docker image interactively**, mapping a local directory to `/workdir` inside the container:
   ```sh
   docker run -it \
       --name "uoc-pscr" \
       -v "${PWD}:/workdir" \
       registry.gitlab.com/uoc/eimt/datascience/gcda/prog-script/docker-environment:2024-2 \
   bash
   ```
4. **Install additional utilities** (e.g., `tree`) inside the running container:
   ```sh
   apt update && apt install -y tree
   ```

## 2. Development Environment

Using **Visual Studio Code** with the **Dev Containers** extension is recommended, particularly for Windows and macOS users. This setup allows working within an active container using VS Code’s remote development features.

### Steps:
1. Install **Visual Studio Code** and the **Dev Containers** extension.
2. Attach VS Code to the running container:
   - Open VS Code and search for `> Dev Containers: Attach to Running Container`.
   - Select the running container.
3. Work inside the `/workdir` directory to ensure all changes persist in the mapped local folder.

For more details, see:
- [VS Code Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
- [VS Code Dev Container Documentation](https://code.visualstudio.com/docs/devcontainers/containers)

### Alternative Setup (For Linux Users)
If using **Docker CLI** instead of Docker Desktop, start an interactive container session from the desired host directory:
   ```sh
   docker run -it \
       --name "uoc-pscr" \
       -v "${PWD}:/workdir" \
       registry.gitlab.com/uoc/eimt/datascience/gcda/prog-script/docker-environment:2024-2 \
   bash
   ```
To stop the container, type `exit`. To restart the same container:
   ```sh
   docker start -ai uoc-pscr
   ```

### Optional: Using Git for Version Control
If you are familiar with Git or want to learn, consider cloning the repository:

1. Create a [GitLab](https://gitlab.com/) account (you can register using a Google account).
2. Access the repository: [UOC Data Science Repository](https://gitlab.com/UOC/eimt/datascience/GCDA/prog-script/docker-environment)
3. Click **Fork** to create a personal copy of the repository.
4. Clone the repository to your local machine:
   ```sh
   git clone https://gitlab.com/your-username/docker-environment.git
   ```
5. If using VS Code, open the cloned repository and leverage **Docker Compose** to simplify container management:
   ```sh
   docker compose run uoc-pscr
   ```

For more details:
- [Git & VS Code](https://code.visualstudio.com/docs/sourcecontrol/overview)
- [Docker Compose Guide](https://docs.docker.com/compose/gettingstarted/)
- [GitLab VS Code Integration](https://docs.gitlab.com/editor_extensions/visual_studio_code/)

## 3. First Bash Script

Create a Bash script to retrieve and display system information.

### Steps:
1. **Create a script** in `/workdir` named `script1_3.sh` with the following content:
   ```sh
   #!/bin/bash
   echo "UOC Pscr 2024-2025-2"
   
   echo "Ubuntu version:"
   lsb_release -a
   
   echo "Regional settings:"
   locale
   
   echo "gawk software: "
   awk -W version 2> /dev/null | head -1
   
   echo "jq software: "
   jq --version
   
   echo "xml software: "
   xmlstarlet --version
   
   echo "csvkit software: "
   apt list --installed csvkit
   
   echo "curl software: " 
   curl --version | head -1
   ```
2. **Grant execution permissions**:
   ```sh
   chmod +x script1_3.sh
   ```
3. **Run the script**:
   ```sh
   ./script1_3.sh
   ```

### Important Notes:
- Ensure all symbols (quotes, hyphens, etc.) are correctly typed.
- Do **not** execute commands manually; run the script as a whole.
- If you see the message `No LSB modules are available`, ignore it—it is not an issue.

---
This repository provides a foundation for working with scripting, automation, and Docker-based environments, and does not overwrite your assignment from Canvas. Happy coding!
