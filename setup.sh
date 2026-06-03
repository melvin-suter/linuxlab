#!/bin/bash

set -e

echo "=== Linux Lab Setup ==="
echo ""

# Check for required disks
echo "Checking disk availability..."
REQUIRED_DISKS=("sda" "sdb" "sdc" "sdd" "sde")
MIN_SIZE=10

for disk in "${REQUIRED_DISKS[@]}"; do
  DEVICE="/dev/$disk"
  if [ ! -e "$DEVICE" ]; then
    echo "ERROR: $DEVICE does not exist"
    exit 1
  fi
  
  SIZE_GB=$(lsblk -bn /dev/$disk | awk '{print int($4/1024/1024/1024)}' | head -1)
  echo "  $DEVICE: ${SIZE_GB}GB"
  
  if [ "$SIZE_GB" -lt "$MIN_SIZE" ]; then
    echo "ERROR: $DEVICE is less than ${MIN_SIZE}GB (got ${SIZE_GB}GB)"
    exit 1
  fi
done

echo "✓ All disks present and sized correctly"
echo ""

# Update package list
echo "Updating package list..."
apt-get update

# Install Docker
echo "Installing Docker..."
DEBIAN_FRONTEND=noninteractive apt-get install -y \
  ca-certificates \
  curl \
  gnupg \
  lsb-release

# Add Docker's official GPG key
mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# Set up Docker repository
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

# Install Docker Engine
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-compose-plugin

# Install docker-compose (standalone)
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

echo "✓ Docker installed"
echo ""

# Start Docker daemon
echo "Starting Docker daemon..."
systemctl start docker
systemctl enable docker

echo "✓ Docker daemon running"
echo ""

# Check Docker installation
echo "Docker version:"
docker --version
echo ""

echo "Docker Compose version:"
docker-compose --version
echo ""

# Bring up containers
echo "Starting containers with docker-compose..."
cd "$(dirname "$0")"
docker-compose up -d

echo ""
echo "✓ Setup complete!"
echo "✓ Containers are running"
docker-compose ps
