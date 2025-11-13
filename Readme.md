## dbmate -https://github.com/amacneil/dbmate?tab=readme-ov-file#mysql

## connectiong
```
export DATABASE_URL="postgres://devops:password@192.168.232.163:5433/mydb?sslmode=disable"
root@dev:/mnt/c/Users/NiranjanJannapureddy# dbmate up

dbmate --url "postgres://devops:password@192.168.232.163:5433/mydb?sslmode=disable" up
Error: could not find migrations directory `./db/migrations`

```

```
# dbmate Installation Guide

## Ubuntu Installation

```bash
# Download the latest release (adjust version as needed)
sudo curl -fsSL -o /usr/local/bin/dbmate https://github.com/amacneil/dbmate/releases/latest/download/dbmate-linux-amd64
sudo chmod +x /usr/local/bin/dbmate

# Verify installation
dbmate --version
```

## Rocky Linux Installation

```bash
# Download the latest release
sudo curl -fsSL -o /usr/local/bin/dbmate https://github.com/amacneil/dbmate/releases/latest/download/dbmate-linux-amd64
sudo chmod +x /usr/local/bin/dbmate

# Verify installation
dbmate --version
```

## Alternative: Install specific version

```bash
# Replace v2.19.0 with desired version
VERSION="v2.19.0"
sudo curl -fsSL -o /usr/local/bin/dbmate https://github.com/amacneil/dbmate/releases/download/${VERSION}/dbmate-linux-amd64
sudo chmod +x /usr/local/bin/dbmate
```

## Prerequisites

Make sure PostgreSQL client is installed:

**Ubuntu:**
```bash
sudo apt update
sudo apt install -y postgresql-client
```

**Rocky Linux:**
```bash
sudo dnf install -y postgresql
```


```
## docker 
```
docker run --rm -it --network=host ghcr.io/amacneil/dbmate --version
```
