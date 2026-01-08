# 🛍️ Shop-Ease E-Commerce Platform

A full-stack e-commerce platform with AI-powered chatbot, real-time notifications, and microservices architecture.

## 🌐 Live Demo

**Frontend:** `https://shop-ease-XXXX.vercel.app` *(Update after deployment)*

**Backend API:** `https://shop-ease-core-api.onrender.com` *(Update after deployment)*

> **Note:** First load may take 30-50 seconds due to free tier cold start. Subsequent loads are fast!

## 📸 Screenshots

*(Add screenshots after deployment)*

## ✨ Features

### Customer Features
- 🛒 **Product Browsing** - Browse products with advanced filtering (category, size, color, season)
- 🔍 **Smart Search** - Elasticsearch-powered product search
- 🖼️ **Visual Search** - AI-powered image search for products
- 🤖 **AI Chatbot** - Intelligent chatbot for product recommendations
- 🛍️ **Shopping Cart** - Add, update, remove items with real-time updates
- 💳 **Checkout** - Secure checkout with VNPay payment integration
- 📦 **Order Tracking** - View order history and track status
- 🔔 **Real-time Notifications** - WebSocket notifications for order updates
- 👤 **User Profile** - Manage profile, addresses, and preferences
- 🌍 **Multi-language** - English and Vietnamese support (i18n)

### Admin Features
- 📊 **Dashboard** - Sales statistics and analytics
- 📦 **Product Management** - CRUD operations for products
- 🏷️ **Category Management** - Manage categories, sizes, colors, labels
- 📋 **Order Management** - View and update order status
- 👥 **User Management** - View user information
- 📈 **Analytics** - Sales reports and visualizations

## 🏗️ Architecture

### Frontend
- **Framework:** React 18.3 + Vite 5.4
- **Language:** TypeScript 5.5
- **State Management:** Redux Toolkit + Redux Persist
- **Routing:** React Router v6
- **UI Libraries:** Ant Design, Material-UI, Tailwind CSS
- **Internationalization:** i18next
- **Real-time:** STOMP WebSocket
- **Deployment:** Vercel (Free tier)

### Backend
- **Framework:** Spring Boot 3.3.4 (Java 17)
- **Architecture:** Microservices (consolidated for deployment)
- **API Gateway:** Spring Cloud Gateway
- **Security:** Spring Security + JWT
- **Database:** MySQL (PlanetScale)
- **Cache:** Redis (Upstash)
- **Search:** Elasticsearch (Bonsai)
- **Deployment:** Render (Free tier)

### Services

#### Core API (Consolidated)
Combines multiple microservices:
- **API Gateway** - Routing, CORS, Circuit Breaker
- **Identity Service** - Authentication, JWT
- **Information Service** - User management
- **Product Service** - Products, orders, cart, reviews
- **Payment Service** - VNPay integration

#### Notification Service
- WebSocket server for real-time notifications
- STOMP protocol for pub/sub messaging

#### Chatbot Service
- **Framework:** Python Flask
- **AI:** OpenAI GPT-4 Turbo
- **Vector Search:** FAISS
- **Features:** Product search, recommendations

### Database Schema
- **MySQL** - Main relational database
  - Users, Products, Orders, Cart
  - Categories, Sizes, Colors, Seasons
  - Addresses, Payments, Reviews
- **Redis** - Caching layer
- **Elasticsearch** - Product search index

## 🚀 Deployment

### Current Deployment (Free Tier - $0/month)

| Component | Platform | Plan | Cold Start |
|-----------|----------|------|------------|
| Frontend | Vercel | Hobby | No |
| Core API | Render | Free | 30-50s |
| Notification | Render | Free | 30-50s |
| Chatbot | Render | Free | 30-50s |
| Database | PlanetScale | Hobby | No |
| Redis | Upstash | Free | No |
| Elasticsearch | Bonsai | Sandbox | No |

**Trade-off:** Services spin down after 15 minutes of inactivity (cold start on next request).

### Deployment Guides

1. **Quick Start:** See `DEPLOYMENT_GUIDE.md`
2. **Checklist:** See `DEPLOYMENT_CHECKLIST.md`
3. **Detailed Plan:** See `.claude/plans/wobbly-dreaming-hammock.md`

## 💻 Local Development

### Prerequisites
- Java 17+
- Node.js 18+
- MySQL 8.0+
- Redis (optional)
- Elasticsearch (optional)

### Backend Setup

```bash
# Navigate to backend directory
cd e-commerce-BE

# Copy environment template
cp .env.example .env

# Edit .env with your local credentials
# DATABASE_URL, REDIS_HOST, etc.

# Build all services
mvn clean install

# Run services (in separate terminals)
# 1. API Gateway
cd api-gateway
mvn spring-boot:run

# 2. Identify Service
cd identify
mvn spring-boot:run

# 3. Product Service
cd product
mvn spring-boot:run

# ... etc for other services
```

### Frontend Setup

```bash
# Navigate to frontend directory
cd shop-ease

# Install dependencies
npm install

# Copy environment template
cp .env.example .env.development

# Edit .env.development
# Set VITE_USE_API_GATEWAY=false for local development

# Run development server
npm run dev

# Access at http://localhost:5173
```

### Chatbot Setup

```bash
# Navigate to chatbot directory
cd ChatbotSupport

# Create virtual environment
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Copy environment template
cp .env.example .env

# Edit .env with your OpenAI API key and database credentials

# Run chatbot server
python src/app.py

# Access at http://localhost:5001
```

## 🔧 Configuration

### Environment Variables

See `.env.example` files in each directory:
- `e-commerce-BE/.env.example` - Backend services
- `shop-ease/.env.example` - Frontend
- `ChatbotSupport/.env.example` - Chatbot

### Required API Keys
- **Cloudinary** - Image uploads (https://cloudinary.com/)
- **OpenAI** - Chatbot AI (https://platform.openai.com/)
- **VNPay** - Payment gateway (https://vnpay.vn/)

## 📦 Tech Stack

### Frontend
- React, TypeScript, Vite
- Redux Toolkit, React Router
- Ant Design, Material-UI, Tailwind
- i18next, STOMP WebSocket
- Axios, Lodash

### Backend
- Spring Boot, Spring Cloud Gateway
- Spring Security, JWT
- Spring Data JPA, Hibernate
- MapStruct, Lombok
- Resilience4j (Circuit Breaker)

### Infrastructure
- MySQL, Redis, Elasticsearch
- Docker, Docker Compose
- Vercel, Render, PlanetScale

### AI/ML
- OpenAI GPT-4 Turbo
- FAISS vector search
- Python Flask

## 🧪 Testing

```bash
# Frontend tests
cd shop-ease
npm run test

# Backend tests
cd e-commerce-BE
mvn test
```

## 📝 Project Structure

```
doantotnghiep/
├── shop-ease/                 # Frontend (React + Vite)
│   ├── src/
│   │   ├── components/        # React components
│   │   ├── pages/             # Page components
│   │   ├── store/             # Redux slices
│   │   ├── service/           # API services
│   │   └── environment.ts     # API configuration
│   ├── vercel.json            # Vercel deployment config
│   └── .env.example           # Environment template
│
├── e-commerce-BE/             # Backend (Spring Boot)
│   ├── api-gateway/           # API Gateway service
│   ├── identify/              # Authentication service
│   ├── information/           # User service
│   ├── product/               # Product service
│   ├── payment/               # Payment service
│   ├── notification/          # WebSocket service
│   ├── common/                # Shared code
│   ├── Dockerfile.core        # Core API Docker config
│   ├── Dockerfile.notification # Notification Docker config
│   └── .env.example           # Environment template
│
├── ChatbotSupport/            # AI Chatbot (Python)
│   ├── src/
│   │   └── app.py             # Flask application
│   ├── Dockerfile             # Chatbot Docker config
│   └── .env.example           # Environment template
│
├── DEPLOYMENT_GUIDE.md        # Detailed deployment instructions
├── DEPLOYMENT_CHECKLIST.md    # Deployment progress tracker
└── export-database.bat        # Database export script
```

## 🤝 Contributing

This is a university project. Not accepting contributions at this time.

## 📄 License

This project is for educational purposes only.

## 👨‍💻 Author

**Your Name**
- GitHub: [@your-username](https://github.com/your-username)
- Email: your.email@example.com

## 🙏 Acknowledgments

- University/Professor name
- Any other acknowledgments

## 📊 Project Status

- ✅ **Completed:** Full-stack e-commerce platform
- ✅ **Deployed:** Live on Vercel and Render (free tier)
- ✅ **Features:** 100% functional (with cold start trade-off)
- 🎓 **Purpose:** University graduation project

---

**⭐ If you find this project helpful, please give it a star!**

**📧 Questions?** Contact at your.email@example.com
