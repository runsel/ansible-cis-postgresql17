#!/bin/bash

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y wget gnupg2 lsb-release software-properties-common

# Add PostgreSQL repository
install -d /etc/apt/keyrings
wget -qO- https://www.postgresql.org/media/keys/ACCC4CF8.asc | gpg --dearmor -o /etc/apt/keyrings/postgresql.gpg
echo "deb [signed-by=/etc/apt/keyrings/postgresql.gpg] http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list

# Install PostgreSQL 17
apt-get update
apt-get install -y postgresql-17 postgresql-contrib-17
