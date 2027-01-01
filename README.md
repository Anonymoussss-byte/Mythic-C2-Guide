# Mythic C2: Installation and Setup Guide

Mythic is an open-source, cross-platform command-and-control (C2) framework designed for collaborative red team operations. Its web interface brings operators, payloads, tasking, and results together in one workspace. A modular architecture allows teams to add agents, communication profiles, and other services as separate components.

This guide covers installing Mythic on Kali Linux, starting the web interface, and using the scripts in this repository to install additional components. Use Mythic only on systems you own or are explicitly authorized to test.

## Contents

- [Resources](#resources)
- [Requirements](#requirements)
- [Installation](#installation)
- [Install project components](#install-project-components)
- [Using the web interface](#using-the-web-interface)

## Resources

- [Mythic documentation](https://docs.mythic-c2.net/version-4.0/home)
- [Mythic source repository](https://github.com/its-a-feature/Mythic)
- [Community agents and C2 profiles](https://mythicmeta.github.io/overview/)
- [Project scripts](https://github.com/Anonymoussss-byte/Mythic-C2-Guide)

## Requirements

- Kali Linux with internet access and sufficient disk space.
- An account with sudo access, Git and Make.
- Docker and Docker Compose, installed using the Kali script below if needed.
- An isolated, authorized lab for any testing.

## Installation

### 1. Update Kali

```bash
sudo apt-get update && sudo apt-get upgrade -y
```

### 2. Download Mythic

```bash
git clone https://github.com/its-a-feature/Mythic --depth 1 --single-branch
cd Mythic
```

### 3. Install Docker

If Docker is not already installed, review and run the Kali installer included in the cloned repository:

```bash
less install_docker_kali.sh
sudo ./install_docker_kali.sh
```

Verify Docker is running before continuing. Follow the official installation documentation if the script or requirements change.

### 4. Build and start Mythic

From the Mythic directory:

```bash
sudo make
sudo ./mythic-cli start
```

The `make` command builds the `mythic-cli` binary. Starting Mythic builds or starts its containers; the first run can take time. Open the URL shown in the output in your browser. The browser and server must have network access to each other.

### 5. Sign in

Mythic stores its generated configuration and credentials in `.env` in the Mythic directory. Inspect it locally:

```bash
sudo cat .env
```

Use the relevant operator credentials to sign in. Keep this file private: do not commit it to GitHub or expose its contents in screenshots or videos. Different accounts have different permissions; follow the documentation for user and operation management.

## Install project components

Mythic uses separate agents, C2 profiles and wrappers. The scripts in this guide are intended to install these components. Run the following from the Mythic directory:

```bash
git clone https://github.com/Anonymoussss-byte/Mythic-C2-Guide.git
cp Mythic-C2-Guide/agents.sh Mythic-C2-Guide/c2.sh Mythic-C2-Guide/wrappers.sh .
```

Review the scripts and their referenced repositories before running them:

```bash
less agents.sh
less c2.sh
less wrappers.sh
chmod +x agents.sh c2.sh wrappers.sh
./agents.sh
./c2.sh
./wrappers.sh
```

Installation can take time and individual components can fail or become incompatible as repositories change. Check each script's output and consult the [community overview](https://mythicmeta.github.io/overview/) for current information.

## Using the web interface

After signing in, explore the installed components and create a payload for an authorized lab according to the [official documentation](https://docs.mythic-c2.net/version-4.0/home). Choose a compatible agent and communication profile for your test environment.

## Core components

Docker runs Mythic's services in separate containers. An agent is software that communicates with Mythic on an authorized test system, while a C2 profile defines a communication method. A wrapper is an optional component used during payload creation; compatibility depends on the selected components.

Mythic and its components belong to their respective authors.
