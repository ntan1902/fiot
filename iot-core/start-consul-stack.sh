#!/bin/bash

echo "🚀 Starting IoT Platform with Consul Service Discovery"
echo "=================================================="

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Start Docker infrastructure
echo -e "${YELLOW}📦 Starting Docker infrastructure (Consul, RabbitMQ, Redis, PostgreSQL)...${NC}"
cd docker
docker compose up -d

# Wait for services to be ready
echo -e "${YELLOW}⏳ Waiting for services to initialize...${NC}"
sleep 15

# Check Consul health
echo -e "${YELLOW}🔍 Checking Consul health...${NC}"
if curl -sf http://localhost:8500/v1/status/leader > /dev/null; then
    echo -e "${GREEN}✅ Consul is healthy${NC}"
else
    echo -e "${RED}❌ Consul is not responding${NC}"
    exit 1
fi

# Check other services
echo -e "${YELLOW}🔍 Checking infrastructure services...${NC}"
docker-compose ps

echo ""
echo -e "${GREEN}✅ Infrastructure started successfully!${NC}"
echo ""
echo "📊 Service URLs:"
echo "  - Consul UI:    http://localhost:8500/ui"
echo "  - RabbitMQ UI:  http://localhost:15672 (guest/guest)"
echo "  - Redis:        localhost:6379"
echo "  - PostgreSQL:   localhost:5433"
echo "  - MailDev:      http://localhost:1080"
echo ""
echo -e "${YELLOW}📝 Next steps:${NC}"
echo "  1. Build services:     mvn clean install -DskipTests"
echo "  2. Start gateway:      cd gateway && mvn spring-boot:run"
echo "  3. Start auth:         cd auth && mvn spring-boot:run"
echo "  4. Start other services as needed"
echo ""
echo "  Check service registration: http://localhost:8500/ui/dc1/services"
echo ""

