#!/bin/bash

echo "🛑 Stopping Smart Email Assistant Services"
echo "=========================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Create logs directory if it doesn't exist
mkdir -p logs

# Function to stop service by PID
stop_service() {
    local service_name=$1
    local pid_file=$2
    
    if [ -f "$pid_file" ]; then
        local pid=$(cat "$pid_file")
        if kill -0 "$pid" 2>/dev/null; then
            echo -e "${YELLOW}Stopping $service_name (PID: $pid)...${NC}"
            kill -15 "$pid"
            sleep 2
            if kill -0 "$pid" 2>/dev/null; then
                echo -e "${RED}Force killing $service_name...${NC}"
                kill -9 "$pid"
            fi
            echo -e "${GREEN}✅ $service_name stopped${NC}"
        else
            echo -e "${YELLOW}$service_name was not running${NC}"
        fi
        rm -f "$pid_file"
    else
        echo -e "${YELLOW}No PID file found for $service_name${NC}"
    fi
}

# Stop services in reverse order
stop_service "Frontend Server" "logs/frontend.pid"
stop_service "API Gateway" "logs/gateway.pid"
stop_service "Email Service" "logs/email-service.pid"
stop_service "Config Server" "logs/config.pid"
stop_service "Eureka Server" "logs/eureka.pid"

# Also kill any remaining processes on these ports
echo ""
echo -e "${YELLOW}Checking for remaining processes on ports...${NC}"

for port in 8761 8889 8081 8085 8082; do
    pid=$(lsof -ti:$port 2>/dev/null)
    if [ ! -z "$pid" ]; then
        echo -e "${RED}Killing process on port $port (PID: $pid)${NC}"
        kill -9 "$pid" 2>/dev/null
    fi
done

echo ""
echo -e "${GREEN}🎉 All services stopped successfully!${NC}"
echo "=========================================="