# 🚀 Smart Email Assistant - Setup Instructions

## Overview
यह एक Smart Email Assistant है जो offline mode में काम करती है। आप emails manage कर सकते हैं, search कर सकते हैं, follow-ups create कर सकते हैं।

## ⚡ Quick Start (Recommended - Frontend Only)

### Frontend Application (Offline Mode)
**सबसे आसान तरीका - कोई database setup की जरूरत नहीं!**

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd new_email
   ```

2. **Start the frontend server:**
   ```bash
   python3 -m http.server 8081
   ```
   या
   ```bash
   python -m http.server 8081
   ```

3. **Open browser:**
   ```
   http://localhost:8081
   ```

4. **Ready to use!**
   - Create users
   - Add emails  
   - Create follow-ups
   - Search emails
   - सब कुछ localStorage में save होता है

---

## 🔧 Full Backend Setup (Optional)

अगर आप backend services भी चलाना चाहते हैं (optional):

### Prerequisites
- Java 11 या higher
- Maven 3.6+
- MySQL 8.0+
- Python 3.x

### Step 1: Database Setup
```sql
-- MySQL में login करें
mysql -u root -p

-- Database बनाएं
CREATE DATABASE IF NOT EXISTS emaildb;

-- Database check करें
SHOW DATABASES;
```

### Step 2: Configuration Changes
आपको सिर्फ **MySQL password** change करना होगा:

#### File 1: `email-service/src/main/resources/application.yml`
```yaml
spring:
  datasource:
    password: YOUR_MYSQL_PASSWORD  # यहाँ अपना MySQL password डालें
```

#### File 2: `config-server/src/main/resources/config/email-service.yml`
```yaml
spring:
  datasource:
    password: YOUR_MYSQL_PASSWORD  # यहाँ अपना MySQL password डालें
```

### Step 3: Start Services (Optional)

#### Option A: Using Startup Script (Recommended)
```bash
# Start all services with Eureka
./start-services.sh

# Stop all services
./stop-services.sh
```

#### Option B: Manual Start (Step by Step)
```bash
# Terminal 1 - Eureka Server (Service Discovery)
cd eureka-server
mvn spring-boot:run

# Terminal 2 - Config Server
cd config-server
mvn spring-boot:run

# Terminal 3 - Email Service  
cd email-service
mvn spring-boot:run

# Terminal 4 - Gateway
cd gateway
mvn spring-boot:run

# Terminal 5 - Frontend
python3 -m http.server 8082
```

---

## 📱 Features

### ✅ Working Features (Frontend)
- **User Management**: Users create/select
- **Email Management**: Add, view, search emails
- **Follow-up System**: Create follow-ups for emails
- **Advanced Search**: Category, sentiment, keyword search
- **Data Persistence**: localStorage में सब save होता है
- **Offline First**: Internet की जरूरत नहीं

### 🔧 Optional Backend Features
- REST APIs
- MySQL database integration
- Microservices architecture
- Config server
- **🆕 Eureka Service Discovery**
- Load balancing
- Service registration and discovery
- Health monitoring

---

## 🚨 Common Issues & Solutions

### Issue 1: Port Already in Use
```bash
# Different port use करें
python3 -m http.server 8082
# Then open: http://localhost:8082
```

### Issue 2: MySQL Connection Error
```bash
# MySQL service start करें
brew services start mysql  # macOS
sudo service mysql start   # Linux
```

### Issue 3: Java Version
```bash
# Java version check करें
java -version
# Java 11+ required
```

---

## 📁 Project Structure

```
new_email/
├── index.html          # Main frontend file
├── script.js           # Core application logic  
├── styles.css          # Styling
├── package.json        # Dependencies (optional)
├── config-server/      # Spring Config Server
├── email-service/      # Email microservice
├── gateway/           # API Gateway
└── SETUP_INSTRUCTIONS.md # This file
```

---

## 🎯 For Your Friend

**सबसे आसान setup:**

1. **Repository clone करें**
2. **MySQL password change करें** (अगर backend use करना है)
3. **Frontend start करें**: `python3 -m http.server 8081`
4. **Browser में खोलें**: `http://localhost:8081`
5. **Done!** 🎉

**कोई database setup की जरूरत नहीं है अगर सिर्फ frontend use करना है!**

---

## 📞 Support

अगर कोई problem आए तो:
1. Frontend सिर्फ Python server से चलाएं
2. Database optional है
3. सब कुछ offline mode में काम करता है
4. localStorage automatic data save करती है

---

## 🆕 Eureka Service Discovery

### What is Eureka?
Eureka automatically discovers and manages all your microservices. Services register themselves and can find each other without hardcoded URLs.

### Benefits:
- **Auto Discovery**: Services automatically find each other
- **Load Balancing**: Requests distributed across service instances  
- **Health Monitoring**: Unhealthy services automatically removed
- **Dynamic Scaling**: Add/remove service instances dynamically

### Eureka Dashboard:
Once started, visit `http://localhost:8761` to see:
- All registered services
- Service health status
- Instance information
- Service URLs

### Service Architecture:
```
Eureka Server (8761) ← All services register here
├── Config Server (8889)
├── Email Service (8081)
├── API Gateway (8085)
└── Frontend (8082)
```

**Happy Coding with Eureka! 🎉**