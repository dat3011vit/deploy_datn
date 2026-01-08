# ✅ Shop-Ease Deployment Checklist

Use this checklist to track your deployment progress. Check off each item as you complete it.

## 📦 Pre-Deployment Preparation

### Code Preparation
- [x] Backend configs externalized (DatabaseConfig.java, RedisConfig.java, etc.)
- [x] Frontend environment variables configured (environment.ts)
- [x] WebSocket URL updated (PopupNotification.tsx)
- [x] API keys secured (no hardcoded secrets)
- [x] Eureka service discovery disabled
- [x] CORS configuration dynamic
- [x] Dockerfiles created (Core API, Notification, Chatbot)

### Local Testing
- [ ] Local MySQL database running
- [ ] Local backend services start successfully
- [ ] Local frontend connects to backend
- [ ] All features work locally

### Git Repository
- [ ] Git repository initialized
- [ ] .gitignore file created (excludes .env, node_modules, target)
- [ ] All changes committed
- [ ] GitHub repository created
- [ ] Code pushed to GitHub main branch

## 💾 Database Migration

### Export Local Data
- [ ] MySQL dump created (`export-database.bat` or manual)
- [ ] Backup file verified (has data, >0 bytes)
- [ ] Backup file saved securely

### PlanetScale Setup
- [ ] PlanetScale account created
- [ ] Database created (shop-ease-db)
- [ ] Connection credentials saved
- [ ] Data imported successfully
- [ ] Import verified (tables exist, row counts match)

### Upstash Redis
- [ ] Upstash account created
- [ ] Redis database created (shop-ease-cache)
- [ ] Connection URL/password saved

### Bonsai Elasticsearch
- [ ] Bonsai account created
- [ ] Cluster created (shop-ease-search, 8.x)
- [ ] Connection URL/credentials saved

## 🔧 Backend Deployment (Render)

### Core API Service
- [ ] Render account created
- [ ] Web Service created (shop-ease-core-api)
- [ ] Docker runtime selected
- [ ] Dockerfile.core path configured
- [ ] Environment variables added:
  - [ ] DATABASE_URL
  - [ ] DB_USERNAME
  - [ ] DB_PASSWORD
  - [ ] REDIS_HOST
  - [ ] REDIS_PORT
  - [ ] REDIS_PASSWORD
  - [ ] ELASTICSEARCH_URL
  - [ ] ELASTICSEARCH_USERNAME
  - [ ] ELASTICSEARCH_PASSWORD
  - [ ] CORS_ORIGINS
  - [ ] JWT_SECRET (generated, 64+ chars)
  - [ ] CLOUDINARY_CLOUD_NAME
  - [ ] CLOUDINARY_API_KEY
  - [ ] CLOUDINARY_API_SECRET
  - [ ] SERVER_PORT=8080
- [ ] Service deployed successfully
- [ ] Build logs checked (no errors)
- [ ] Health endpoint working: `/actuator/health`
- [ ] Service URL saved: `https://shop-ease-core-api.onrender.com`

### Notification Service
- [ ] Web Service created (shop-ease-notifications)
- [ ] Docker runtime selected
- [ ] Dockerfile.notification path configured
- [ ] Environment variables added:
  - [ ] DATABASE_URL (same as Core API)
  - [ ] DB_USERNAME
  - [ ] DB_PASSWORD
  - [ ] CORS_ORIGINS
  - [ ] SERVER_PORT=8888
- [ ] Service deployed successfully
- [ ] WebSocket endpoint accessible
- [ ] Service URL saved: `https://shop-ease-notifications.onrender.com`

### Chatbot Service
- [ ] Web Service created (shop-ease-chatbot)
- [ ] Docker runtime selected
- [ ] ChatbotSupport/Dockerfile path configured
- [ ] Environment variables added:
  - [ ] DB_HOST (PlanetScale)
  - [ ] DB_PORT=3306
  - [ ] DB_NAME
  - [ ] DB_USER
  - [ ] DB_PASSWORD
  - [ ] OPENAI_API_KEY
  - [ ] FLASK_PORT=5000
  - [ ] FLASK_ENV=production
  - [ ] FLASK_DEBUG=False
- [ ] Service deployed successfully
- [ ] Health endpoint working
- [ ] Service URL saved: `https://shop-ease-chatbot.onrender.com`

## 🎨 Frontend Deployment (Vercel)

### Vercel Setup
- [ ] Vercel account created
- [ ] GitHub repository connected
- [ ] Project imported

### Configuration
- [ ] Root directory set: `shop-ease`
- [ ] Framework preset: Vite
- [ ] Build command: `npm run build`
- [ ] Output directory: `dist`
- [ ] Environment variables added:
  - [ ] VITE_USE_API_GATEWAY=true
  - [ ] VITE_API_GATEWAY_URL (Render Core API URL)
  - [ ] VITE_WS_NOTIFICATION_URL (Render Notification URL with wss://)
  - [ ] VITE_CHATBOT_URL (Render Chatbot URL)

### Deployment
- [ ] First deployment completed
- [ ] Build successful (no errors)
- [ ] vercel.json configuration applied
- [ ] Vercel URL saved: `https://shop-ease-XXXX.vercel.app`

### CORS Update
- [ ] Backend Core API CORS_ORIGINS updated with exact Vercel URL
- [ ] Backend Notification CORS_ORIGINS updated
- [ ] Backend services redeployed
- [ ] CORS errors resolved

## 🧪 Testing

### Basic Functionality
- [ ] **First Load Test (Cold Start)**
  - [ ] Waited 30-50 seconds for services to wake up
  - [ ] Page loads successfully after cold start

### Authentication
- [ ] User registration works
- [ ] User login successful
- [ ] JWT token stored in browser
- [ ] Protected routes accessible after login

### Product Features
- [ ] Homepage displays products
- [ ] Product search works (Elasticsearch)
- [ ] Product filtering (category, size, color)
- [ ] Product details page loads
- [ ] Product images load (Cloudinary)

### Shopping Cart
- [ ] Add product to cart
- [ ] Update cart quantity
- [ ] Remove item from cart
- [ ] Cart persists across sessions (Redux persist)

### Checkout & Orders
- [ ] Checkout flow completes
- [ ] Order created in database
- [ ] Order appears in user's order history
- [ ] Payment integration works (if enabled)

### Real-time Features
- [ ] WebSocket connects (check browser console)
- [ ] Notifications display (bell icon)
- [ ] Real-time updates work

### Chatbot
- [ ] Chatbot responds to messages
- [ ] Product search via chatbot works
- [ ] Cold start delay acceptable (30-50s)

### Admin Features (if applicable)
- [ ] Admin login works
- [ ] Dashboard displays statistics
- [ ] Product management (CRUD) works
- [ ] Order management works

### Multi-language
- [ ] Language switching works (i18n)
- [ ] Translations display correctly

### Performance
- [ ] **Subsequent loads fast (<2s) after cold start**
- [ ] No console errors
- [ ] No network errors (check DevTools)
- [ ] Images optimized and load quickly

## 📊 Monitoring Setup (Optional)

### UptimeRobot
- [ ] UptimeRobot account created
- [ ] Monitor added for Core API
- [ ] Monitor added for Notification service
- [ ] Monitor added for Chatbot
- [ ] Ping interval: 14 minutes
- [ ] Email alerts configured

### Usage Monitoring
- [ ] PlanetScale storage monitored (5GB limit)
- [ ] Upstash requests monitored (10K/day limit)
- [ ] Bonsai storage monitored (125MB limit)
- [ ] Vercel analytics enabled

## 🔒 Security

### Secrets Management
- [ ] All .env files in .gitignore
- [ ] No secrets committed to GitHub
- [ ] JWT secret is strong (64+ random chars)
- [ ] Different secrets for dev/production
- [ ] Cloudinary keys not exposed in frontend
- [ ] OpenAI key secured

### Production Security
- [ ] HTTPS enabled (automatic on Vercel/Render)
- [ ] CORS restricted to specific Vercel domain
- [ ] Security headers added (vercel.json)
- [ ] Database SSL/TLS enabled (PlanetScale default)

### Account Security
- [ ] Strong passwords on all accounts
- [ ] 2FA enabled on GitHub
- [ ] 2FA enabled on Vercel (recommended)
- [ ] 2FA enabled on Render (recommended)

## 📝 Documentation

### Project Documentation
- [ ] README.md updated with deployment info
- [ ] Live demo URL added to README
- [ ] Architecture diagram created (optional)
- [ ] Environment variables documented

### Portfolio/Resume
- [ ] Project added to portfolio
- [ ] Live demo link included
- [ ] Screenshots/video walkthrough created
- [ ] Tech stack listed
- [ ] Deployment strategy explained

## 🎉 Post-Deployment

### Backup & Maintenance
- [ ] Database backup schedule created (monthly)
- [ ] Backup tested (can restore)
- [ ] Secret rotation schedule (quarterly)

### Sharing
- [ ] Demo URL shared with professor/instructor
- [ ] Demo URL added to resume
- [ ] Project shared on LinkedIn
- [ ] GitHub repository set to public (if desired)

### Future Improvements
- [ ] CI/CD pipeline (GitHub Actions) - optional
- [ ] Error tracking (Sentry free tier) - optional
- [ ] Performance monitoring - optional
- [ ] CDN for images - optional

## ⏱️ Estimated Time

- [ ] **Database Migration:** 30 minutes
- [ ] **Backend Deployment:** 45 minutes
- [ ] **Frontend Deployment:** 15 minutes
- [ ] **Testing:** 30 minutes
- [ ] **Total:** ~2 hours

## ✅ Deployment Complete!

**Once all items are checked:**

🎊 **Congratulations!** Your Shop-Ease e-commerce application is now live!

**Your URLs:**
- Frontend: `https://shop-ease-XXXX.vercel.app`
- Backend API: `https://shop-ease-core-api.onrender.com`
- Notifications: `https://shop-ease-notifications.onrender.com`
- Chatbot: `https://shop-ease-chatbot.onrender.com`

**Next Steps:**
1. Monitor services for first 24 hours
2. Share demo with instructors/recruiters
3. Add to portfolio
4. Consider upgrades if needed (paid tiers for no cold start)

---

**Need Help?**
- See: `DEPLOYMENT_GUIDE.md` for detailed instructions
- Check: Render logs, Vercel logs, browser console
- Review: Troubleshooting section in guide
