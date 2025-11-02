#!/usr/bin/env bash

# ==============================================================================
# 07-databases.sh - Setup and start database services
# ==============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Database Services Configuration${NC}"
echo -e "${YELLOW}This script will start and configure database services.${NC}\n"

echo -e "${BLUE}[1/4] PostgreSQL${NC}"

# Check if Postgres.app is installed
if [ -d "/Applications/Postgres.app" ]; then
    echo -e "${GREEN}✓ Postgres.app found${NC}"

    # Check if Postgres.app is running
    if pgrep -q Postgres; then
        echo -e "${GREEN}✓ Postgres.app is already running${NC}"
    else
        echo -e "${YELLOW}Starting Postgres.app...${NC}"
        open -a Postgres
        sleep 2
        echo -e "${GREEN}✓ Postgres.app started${NC}"
    fi

    echo -e "${YELLOW}Connection info:${NC}"
    echo -e "  Host: localhost"
    echo -e "  Port: 5432"
    echo -e "  User: $(whoami)"
    echo -e "  Versions: 13, 14, 15, 16, 17, 18 (switchable via GUI)"
else
    echo -e "${YELLOW}⚠ Postgres.app not found${NC}"
    echo -e "${YELLOW}Please install from: https://postgresapp.com/${NC}"
    echo -e "${YELLOW}Or download: https://github.com/PostgresApp/PostgresApp/releases/download/v2.9/Postgres-2.9-13-14-15-16-17-18.dmg${NC}"
fi

echo -e "\n${BLUE}[2/4] Redis${NC}"

# Check if Redis is installed
if brew list redis &>/dev/null; then
    echo -e "${GREEN}✓ Redis found${NC}"

    echo -e "${YELLOW}Starting Redis...${NC}"
    brew services start redis || echo -e "${YELLOW}Service may already be running${NC}"

    echo -e "${GREEN}✓ Redis service started${NC}"
    echo -e "${YELLOW}Connection info:${NC}"
    echo -e "  Host: localhost"
    echo -e "  Port: 6379"
else
    echo -e "${YELLOW}Redis not found. Skipping...${NC}"
fi

echo -e "\n${BLUE}[3/4] MongoDB${NC}"

# Check if MongoDB is installed
if brew list mongodb-community &>/dev/null; then
    echo -e "${GREEN}✓ MongoDB found${NC}"

    echo -e "${YELLOW}Starting MongoDB...${NC}"
    brew services start mongodb-community || echo -e "${YELLOW}Service may already be running${NC}"

    echo -e "${GREEN}✓ MongoDB service started${NC}"
    echo -e "${YELLOW}Connection info:${NC}"
    echo -e "  Host: localhost"
    echo -e "  Port: 27017"
else
    echo -e "${YELLOW}MongoDB not found. Skipping...${NC}"
fi

echo -e "\n${BLUE}[4/4] Memcached${NC}"

# Check if Memcached is installed
if brew list memcached &>/dev/null; then
    echo -e "${GREEN}✓ Memcached found${NC}"

    echo -e "${YELLOW}Starting Memcached...${NC}"
    brew services start memcached || echo -e "${YELLOW}Service may already be running${NC}"

    echo -e "${GREEN}✓ Memcached service started${NC}"
else
    echo -e "${YELLOW}Memcached not found. Skipping...${NC}"
fi

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ Database services configured!${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "\n${YELLOW}List all running services:${NC}"
echo -e "  brew services list"

echo -e "\n${YELLOW}To stop a service:${NC}"
echo -e "  brew services stop <service-name>"

echo -e "\n${YELLOW}To restart a service:${NC}"
echo -e "  brew services restart <service-name>"
