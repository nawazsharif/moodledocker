
# Moodle Docker Environment

This repository provides a Docker-based development and testing environment for Moodle. It includes all necessary services and configuration to run Moodle locally with minimal setup.

## Features
- Pre-configured Docker Compose setup
- Separate containers for web server, database, and other services
- Persistent storage for Moodle data
- Easy configuration and extension

## Getting Started

### Prerequisites
- [Docker](https://www.docker.com/get-started)
- [Docker Compose](https://docs.docker.com/compose/)

### Setup
1. Clone this repository:
   ```sh
   git clone <your-repo-url>
   cd moodle-docker
   ```
2. Copy the sample config if needed:
   ```sh
   cp html/config-dist.php html/config.php
   # or for webroot
   cp webroot/config-dist.php webroot/config.php
   ```
3. Start the containers:
   ```sh
   docker-compose up -d
   ```
4. Access Moodle in your browser at [http://localhost:8080](http://localhost:8080) (or the port you configured).

### Stopping the Environment
```sh
docker-compose down
```

## Directory Structure
- `html/` or `webroot/`: Moodle source code
- `moodledata/`: Persistent Moodle data (file uploads, cache, etc.)
- `docker-compose.yml`: Docker Compose configuration
- `Dockerfile`: Customizations for the web server container

## Customization
- Modify `docker-compose.yml` to add or change services
- Place custom plugins or themes in the appropriate subdirectories of `html/` or `webroot/`

## Troubleshooting
- Ensure no other service is using the configured ports
- Check logs with `docker-compose logs`
- Remove and rebuild containers if you encounter persistent issues

## License
This project is provided for development and testing purposes. See the Moodle license in the `html/` or `webroot/` directory for details.

---
For more information, visit the [official Moodle documentation](https://moodle.org/).
