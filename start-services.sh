#!/bin/bash

echo "🚀 Starting Smart Email Assistant with Eureka Service Discovery"
echo "=============================================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo ""
echo -e "${BLUE}Step 1: Starting Eureka Server (Port 8761)${NC}"
echo "-------------------------------------------"
cd eureka-server
mvn spring-boot:run > ../logs/eureka.log 2>&1 &
EUREKA_PID=$!
echo -e "${GREEN}✅ Eureka Server started with PID: $EUREKA_PID${NC}"
cd ..

sleep 10

echo ""
echo -e "${BLUE}Step 2: Starting Config Server (Port 8889)${NC}"
echo "-------------------------------------------"
cd config-server
mvn spring-boot:run > ../logs/config.log 2>&1 &
CONFIG_PID=$!
echo -e "${GREEN}✅ Config Server started with PID: $CONFIG_PID${NC}"
cd ..

sleep 10

echo ""
echo -e "${BLUE}Step 3: Starting Email Service (Port 8081)${NC}"
echo "-------------------------------------------"
cd email-service
mvn spring-boot:run > ../logs/email-service.log 2>&1 &
EMAIL_PID=$!
echo -e "${GREEN}✅ Email Service started with PID: $EMAIL_PID${NC}"
cd ..

sleep 10

echo ""
echo -e "${BLUE}Step 4: Starting API Gateway (Port 8085)${NC}"
echo "-------------------------------------------"
cd gateway
mvn spring-boot:run > ../logs/gateway.log 2>&1 &
GATEWAY_PID=$!
echo -e "${GREEN}✅ API Gateway started with PID: $GATEWAY_PID${NC}"
cd ..

sleep 5

echo ""
echo -e "${BLUE}Step 5: Starting Frontend Server (Port 8081)${NC}"
echo "-------------------------------------------"
python3 -m http.server 8082 > logs/frontend.log 2>&1 &
FRONTEND_PID=$!
echo -e "${GREEN}✅ Frontend Server started with PID: $FRONTEND_PID${NC}"

echo ""
echo "=============================================================="
echo -e "${GREEN}🎉 All services started successfully!${NC}"
echo "=============================================================="
echo ""
echo -e "${YELLOW}📋 Service URLs:${NC}"
echo -e "   🌐 Eureka Dashboard: ${BLUE}http://localhost:8761${NC}"
echo -e "   ⚙️  Config Server:    ${BLUE}http://localhost:8889${NC}"
echo -e "   📧 Email Service:     ${BLUE}http://localhost:8081${NC}"
echo -e "   🚪 API Gateway:       ${BLUE}http://localhost:8085${NC}"
echo -e "   🖥️  Frontend:         ${BLUE}http://localhost:8082${NC}"
echo ""
echo -e "${YELLOW}📊 Health Checks:${NC}"
echo -e "   • Eureka:       ${BLUE}http://localhost:8761/actuator/health${NC}"
echo -e "   • Config:       ${BLUE}http://localhost:8889/actuator/health${NC}"
echo -e "   • Email Service: ${BLUE}http://localhost:8081/actuator/health${NC}"
echo -e "   • Gateway:      ${BLUE}http://localhost:8085/actuator/health${NC}"
echo ""
echo -e "${YELLOW}🔍 Service Discovery:${NC}"
echo -e "   All services will automatically register with Eureka!"
echo -e "   Check the Eureka Dashboard to see registered services."
echo ""
echo -e "${RED}🛑 To stop all services, run: ./stop-services.sh${NC}"
echo ""

# Save PIDs for cleanup
echo "$EUREKA_PID" > logs/eureka.pid
echo "$CONFIG_PID" > logs/config.pid
echo "$EMAIL_PID" > logs/email-service.pid
echo "$GATEWAY_PID" > logs/gateway.pid
echo "$FRONTEND_PID" > logs/frontend.pid

echo -e "${GREEN}Process IDs saved in logs/ directory${NC}"