#!/bin/bash

PYTHON_VERSION=3.9.23

echo "Checking and installing necessary system packages..."
if ! which sudo >/dev/null; then
# I am assuming i am root hence installing sudo will succeed 
apt-get update -qq && apt-get install sudo -y
fi 

if ! which curl >/dev/null; then
sudo apt-get update -qq && sudo apt-get install curl -y
fi 

# determine system architecture 
arch=$(uname -i)

if [ $arch == "arm64" ]; then
   arch="aarch64"
fi

# download master json file 
echo "Getting download information..."
curl -L -o download.json https://raw.githubusercontent.com/astral-sh/uv/refs/heads/main/crates/uv-python/download-metadata.json

# get download url for python version without jq
python_package="cpython-${PYTHON_VERSION}-linux-${arch}-gnu"
download_url=$(grep -A 20 "\"$python_package\":" download.json | grep -m 1 "\"url\":" | sed -E 's/.*"url": ?"([^"]+)".*/\1/')

# name of file to download
download_file=$(basename "$download_url")

# download tarball
echo "Downloading Python $PYTHON_VERSION..."
curl -L -o "$download_file" "$download_url"

# create canonical directory and extract tar ball 
sudo mkdir -p /opt/python/$PYTHON_VERSION

echo "installing Python $PYTHON_VERSION..."
sudo tar xf \
  "$download_file" \
  -C /opt/python/$PYTHON_VERSION --strip-components=1

# cleanup
rm -f download.json "$download_file"
