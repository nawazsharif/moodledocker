
# Moodle Docker Environment

A professional, flexible Docker-based development environment for Moodle with support for multiple versions.

> **Note:** This repository does NOT include Moodle source code. Moodle is automatically downloaded based on your configuration.

## Features

- 🚀 **Dynamic Version Control** - Easily switch between Moodle versions (4.4, 4.5, 5.0, etc.)
- 🐳 **Docker-based** - Consistent development environment across all platforms
- 🔧 **PHP 8.4** with Apache web server
- 💾 **MySQL 8.4** database server
- 📦 **Automatic Installation** - Moodle downloads and installs automatically
- 💿 **Persistent Storage** - Your data and code persist between restarts
- ⚙️ **Pre-configured** - Optimized PHP settings for Moodle

## Prerequisites

- [Docker](https://www.docker.com/get-started)
- [Docker Compose](https://docs.docker.com/compose/)

## Quick Start

1. **Clone this repository:**
   ```sh
   git clone <your-repo-url>
   cd moodle-docker
   ```

2. **Configure Moodle version (optional):**

   Edit `docker-compose.yml` and set your desired version:
   ```yaml
   environment:
     - MOODLE_VERSION=5.0    # Options: 4.4, 4.5, 5.0, etc.
   ```

3. **Start the containers:**
   ```sh
   docker-compose up -d
   ```

   On first run, the container will:
   - Download the specified Moodle version automatically
   - Set up proper file permissions
   - Start the web server

   This may take a few minutes.

4. **Complete Moodle installation:**
   - Open [http://localhost:8080](http://localhost:8080) in your browser
   - Follow the Moodle installation wizard
   - Use these database credentials:
     - **Database type:** MySQL
     - **Database host:** `db`
     - **Database name:** `moodle`
     - **Database user:** `moodle`
     - **Database password:** `moodle`
   - **Data directory:** `/var/www/moodledata`

5. **Stop the containers:**
   ```sh
   docker-compose down
   ```

## Switching Moodle Versions

To switch to a different Moodle version:

1. **Stop and remove containers:**
   ```sh
   docker-compose down
   ```

2. **Remove existing Moodle installation:**
   ```sh
   rm -rf webroot/* moodledata/*
   ```

3. **Update version in docker-compose.yml:**
   ```yaml
   environment:
     - MOODLE_VERSION=4.5    # Change to desired version
   ```

4. **Start containers with new version:**
   ```sh
   docker-compose up -d
   ```

### Supported Versions

- `5.0` - Moodle 5.0.x (latest stable)
- `4.5` - Moodle 4.5.x (latest stable)
- `4.4` - Moodle 4.4.x (latest stable)
- `4.3` - Moodle 4.3.x (latest stable)
- `4.2` - Moodle 4.2.x (latest stable)
- `4.1` - Moodle 4.1.x (latest stable)

The system automatically downloads the latest stable release within the specified major version.

## Directory Structure

```
.
├── docker-compose.yml       # Docker Compose configuration
├── Dockerfile              # Web server container configuration
├── .docker/                # Docker configuration files
│   ├── entrypoint.sh      # Smart startup script
│   └── php.ini            # PHP configuration
├── moodledata/            # Moodle data directory (auto-created)
└── webroot/               # Moodle source code (auto-downloaded)
```

## Configuration

### Environment Variables

The following environment variables can be configured in `docker-compose.yml`:

| Variable | Default | Description |
|----------|---------|-------------|
| `MOODLE_VERSION` | `5.0` | Moodle version to download (e.g., 4.4, 4.5, 5.0) |
| `MOODLE_DOWNLOAD_METHOD` | `stable` | Download method: `stable` (recommended) |
| `MOODLE_DOCKER_DBTYPE` | `mysqli` | Database driver type |
| `MOODLE_DOCKER_DBHOST` | `db` | Database hostname |
| `MOODLE_DOCKER_DBNAME` | `moodle` | Database name |
| `MOODLE_DOCKER_DBUSER` | `moodle` | Database username |
| `MOODLE_DOCKER_DBPASS` | `moodle` | Database password |

## Important Notes

- **Moodle code is NOT in Git:** Source code is automatically downloaded based on `MOODLE_VERSION`
- **Version detection:** The startup script detects if Moodle is already installed and skips download
- **Persistent data:** Both `moodledata/` and `webroot/` are mounted as volumes
- **First run:** Initial startup takes 2-5 minutes for download and extraction
- **Colored logs:** The entrypoint script provides colored, informative logs for easier debugging

## Customization

### Add Custom Plugins
Place custom plugins in `webroot/` after Moodle is installed:
```sh
cp -r my-plugin webroot/mod/
```

### Modify PHP Settings
Edit `.docker/php.ini` and rebuild:
```sh
docker-compose up -d --build
```

### Change Database Credentials
Edit environment variables in `docker-compose.yml` and recreate containers.

## Accessing Services

- **Moodle:** http://localhost:8080
- **MySQL:** localhost:3308
  - User: `moodle`
  - Password: `moodle`
  - Root password: `root`

## Troubleshooting

### Common Issues

**Port already in use:**
- Change ports in `docker-compose.yml` if 8080 or 3308 are already taken

**Download fails:**
- Check your internet connection
- Verify the Moodle version exists: https://download.moodle.org/
- Check container logs: `docker-compose logs moodle`

**Permission errors:**
- The entrypoint script automatically sets permissions, but you can manually fix them:
  ```sh
  docker-compose exec moodle chown -R www-data:www-data /var/www/html
  docker-compose exec moodle chown -R www-data:www-data /var/www/moodledata
  ```

**Wrong version installed:**
- Remove webroot and restart:
  ```sh
  docker-compose down
  rm -rf webroot/*
  docker-compose up -d
  ```

### Useful Commands

**View colored startup logs:**
```sh
docker-compose logs -f moodle
```

**Check installed Moodle version:**
```sh
docker-compose exec moodle grep '$release' /var/www/html/version.php
```

**Access MySQL directly:**
```sh
docker-compose exec db mysql -u moodle -pmoodle moodle
```

**Restart Apache without stopping container:**
```sh
docker-compose exec moodle apache2ctl graceful
```

**Reset everything:**
```sh
docker-compose down -v
rm -rf webroot/* moodledata/*
docker-compose up -d
```

## License

This Docker environment is provided for development purposes. Moodle is licensed under the GNU GPL v3 or later. See the [official Moodle license](https://moodle.org/legal/) for details.

---

For more information about Moodle development, visit:
- [Moodle Documentation](https://moodle.org/docs)
- [Moodle Developer Documentation](https://moodledev.io/)
