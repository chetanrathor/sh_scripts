#!/bin/bash

# Update the package list
echo "Updating package list..."
sudo apt update

# Install required dependencies
echo "Installing dependencies..."
sudo apt install -y curl ca-certificates gnupg lsb-release

# Add the pgAdmin APT repository
echo "Adding pgAdmin repository..."
curl https://www.pgadmin.org/static/packages_pgadmin_org.pub | sudo gpg --dearmor -o /usr/share/keyrings/pgadmin-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/pgadmin-keyring.gpg] https://ftp.postgresql.org/pub/pgadmin/pgadmin4/apt/$(lsb_release -cs) pgadmin4 main" | sudo tee /etc/apt/sources.list.d/pgadmin4.list

# Update the package list again to include the pgAdmin repository
echo "Updating package list for pgAdmin..."
sudo apt update

# Install pgAdmin
echo "Installing pgAdmin..."
sudo apt install -y pgadmin4

# Configure pgAdmin (server mode)
echo "Configuring pgAdmin..."
sudo /usr/pgadmin4/bin/setup-web.sh

echo "pgAdmin installation and setup complete."

