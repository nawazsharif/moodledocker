#!/bin/bash
set -e

# Configuration
MOODLE_VERSION=${MOODLE_VERSION:-"5.0"}
MOODLE_DOWNLOAD_METHOD=${MOODLE_DOWNLOAD_METHOD:-"stable"}
WWW_ROOT="/var/www/html"
DATA_ROOT="/var/www/moodledata"

# Color output for better readability
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to determine download URL based on version
get_moodle_url() {
    local version=$1
    local method=$2

    # Convert version format (e.g., 4.5, 5.0) to stable branch number
    local branch=$(echo "$version" | tr -d '.')

    case "$method" in
        stable)
            echo "https://download.moodle.org/download.php/direct/stable${branch}/moodle-latest-${branch}.zip"
            ;;
        git)
            # For git clone method (future enhancement)
            echo "https://github.com/moodle/moodle.git"
            ;;
        *)
            echo "https://download.moodle.org/download.php/direct/stable${branch}/moodle-latest-${branch}.zip"
            ;;
    esac
}

# Set proper permissions
set_permissions() {
    log_info "Setting proper file permissions..."
    chown -R www-data:www-data "$WWW_ROOT" || true
    chown -R www-data:www-data "$DATA_ROOT" || true
    chmod -R 755 "$WWW_ROOT" || true
    chmod -R 770 "$DATA_ROOT" || true
}

# Download and install Moodle
install_moodle() {
    local version=$1
    local url=$(get_moodle_url "$version" "$MOODLE_DOWNLOAD_METHOD")

    log_info "Downloading Moodle ${version}..."
    log_info "Download URL: $url"

    if ! curl -f -o /tmp/moodle.zip -L "$url"; then
        log_error "Failed to download Moodle ${version}"
        log_error "Please check if version ${version} exists at moodle.org"
        exit 1
    fi

    log_info "Extracting Moodle archive..."
    if ! unzip -q /tmp/moodle.zip -d /tmp; then
        log_error "Failed to extract Moodle archive"
        exit 1
    fi

    log_info "Installing Moodle to $WWW_ROOT..."
    cp -R /tmp/moodle/* "$WWW_ROOT/"

    log_info "Cleaning up temporary files..."
    rm -rf /tmp/moodle /tmp/moodle.zip

    set_permissions

    log_info "Moodle ${version} installed successfully!"
}

# Main execution
log_info "Starting Moodle Docker container..."
log_info "Moodle Version: ${MOODLE_VERSION}"
log_info "Download Method: ${MOODLE_DOWNLOAD_METHOD}"

# Always set permissions
set_permissions

# Check if Moodle needs to be installed
if [ ! -f "$WWW_ROOT/version.php" ]; then
    log_warn "Moodle not found in $WWW_ROOT"
    install_moodle "$MOODLE_VERSION"
else
    log_info "Moodle already installed, skipping download"
    # Optionally check version mismatch
    if [ -f "$WWW_ROOT/version.php" ]; then
        INSTALLED_VERSION=$(grep '\$release' "$WWW_ROOT/version.php" | head -1 | sed "s/.*'\([^']*\)'.*/\1/" || echo "unknown")
        log_info "Installed Moodle version: $INSTALLED_VERSION"
    fi
fi

log_info "Starting Apache web server..."
exec apache2-foreground
