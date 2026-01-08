# 🚀 Shop-Ease E-Commerce - Deployment Guide

Complete step-by-step guide to deploy Shop-Ease on 100% FREE cloud platforms.

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Phase 1: Prepare Local Environment](#phase-1-prepare-local-environment)
3. [Phase 2: Database Migration](#phase-2-database-migration)
4. [Phase 3: Backend Deployment](#phase-3-backend-deployment)
5. [Phase 4: Frontend Deployment](#phase-4-frontend-deployment)
6. [Phase 5: Testing](#phase-5-testing)
7. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### Required Accounts (All FREE)

- [ ] GitHub account - https://github.com/signup
- [ ] Vercel account - https://vercel.com/signup
- [ ] Render account - https://render.com/register
- [ ] PlanetScale account - https://planetscale.com/
- [ ] Upstash account - https://upstash.com/
- [ ] Bonsai account - https://bonsai.io/signup

### Required Tools

- [ ] Git installed
- [ ] MySQL installed (for local export)
- [ ] Node.js 18+ installed
- [ ] Java 17+ installed (for local testing)

---

## Phase 1: Prepare Local Environment

### Step 1.1: Verify Code Changes

All configuration files have been updated to use environment variables. Verify:

```bash
# Check backend config
cat e-commerce-BE/common/src/main/java/com/common/configs/DatabaseConfig.java
# Should see @Value annotations

# Check frontend config
cat shop-ease/src/environment.ts
# Should see import.meta.env usage
```

### Step 1.2: Create Git Repository (if not exists)

```bash
cd C:\Users\PC\OneDrive\Desktop\doantotnghiep

# Initialize git (if not already)
git init

# Create .gitignore
echo "node_modules/" > .gitignore
echo "target/" >> .gitignore
echo ".env" >> .gitignore
echo "*.log" >> .gitignore

# Add all files
git add .

# Commit changes
git commit -m "Prepare for cloud deployment: externalize configs, add Dockerfiles"

# Create GitHub repository and push
# Go to https://github.com/new
# Then:
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git branch -M main
git push -u origin main
```

### Step 1.3: Export Local Database

**Option A: Using provided script (Windows)**

```bash
# Run the export script
export-database.bat

# This will create: ecommerce_backup_YYYYMMDD_HHMMSS.sql
```

**Option B: Manual export**

```bash
cd C:\Users\PC\OneDrive\Desktop\doantotnghiep

mysqldump -u root -pdm17102002 ecommerce > ecommerce_backup.sql

# Verify file exists and has data
dir ecommerce_backup.sql
```

**⚠️ Important:** Keep this backup file safe! You'll need it in Phase 2.

---

## Phase 2: Database Migration

### Step 2.1: Setup PlanetScale MySQL

1. **Sign up:** https://planetscale.com/
2. **Create database:**
   - Click "New database"
   - Name: `shop-ease-db`
   - Region: Choose closest (e.g., `AWS us-east-1`)
   - Plan: **Hobby (Free)**
   - Click "Create database"

3. **Get connection details:**
   - Click database → "Connect"
   - Select "General"
   - Copy connection string: `mysql://user:pass@host/db`
   - Save these credentials:
     ```
     Host: xxxx.connect.psdb.cloud
     Username: xxxx
     Password: xxxx
     Database: shop-ease-db
     ```

4. **Import data:**

   **Option A: Using PlanetScale CLI (Recommended)**
   ```bash
   # Install PlanetScale CLI
   # Windows: scoop install pscale
   # Mac: brew install planetscale/tap/pscale

   # Login
   pscale auth login

   # Import data
   pscale database restore-dump shop-ease-db main --dir ecommerce_backup.sql
   ```

   **Option B: Using MySQL client**
   ```bash
   mysql -h YOUR_HOST.connect.psdb.cloud -u YOUR_USER -pYOUR_PASSWORD shop-ease-db < ecommerce_backup.sql
   ```

5. **Verify import:**
   ```bash
   pscale shell shop-ease-db main

   # In the shell:
   SHOW TABLES;
   SELECT COUNT(*) FROM users;
   SELECT COUNT(*) FROM products;
   ```

### Step 2.2: Setup Upstash Redis

1. **Sign up:** https://upstash.com/
2. **Create Redis database:**
   - Click "Create Database"
   - Name: `shop-ease-cache`
   - Type: **Regional**
   - Region: Choose closest
   - Click "Create"

3. **Get connection details:**
   - Click database → "Details"
   - Copy:
     ```
     Endpoint: xxxx.upstash.io
     Port: 6379
     Password: xxxx
     ```
   - Or copy full Redis URL: `redis://default:PASSWORD@HOST:6379`

### Step 2.3: Setup Bonsai Elasticsearch

1. **Sign up:** https://bonsai.io/signup
2. **Create cluster:**
   - Click "Create cluster"
   - Name: `shop-ease-search`
   - Plan: **Sandbox (Free - 125MB)**
   - Version: **8.x** (latest)
   - Region: Choose closest
   - Click "Create cluster"

3. **Get connection details:**
   - Click cluster → "Access"
   - Copy:
     ```
     URL: https://user:pass@host:port
     Username: xxxx
     Password: xxxx
     ```

---

## Phase 3: Backend Deployment

### Step 3.1: Deploy Core API to Render

1. **Go to Render:** https://render.com/
2. **Sign up** with GitHub
3. **New Web Service:**
   - Click "New +" → "Web Service"
   - Connect your GitHub repository
   - Select repository

4. **Configure service:**
   ```
   Name: shop-ease-core-api
   Region: Oregon (US West) or closest
   Branch: main
   Root Directory: e-commerce-BE
   Runtime: Docker
   Dockerfile Path: Dockerfile.core
   Instance Type: Free
   ```

5. **Add Environment Variables:**

   Click "Advanced" → "Add Environment Variable"

   ```bash
   # Database (from PlanetScale)
   DATABASE_URL=jdbc:mysql://YOUR_HOST.connect.psdb.cloud/shop-ease-db?sslMode=VERIFY_IDENTITY
   DB_USERNAME=your_planetscale_user
   DB_PASSWORD=your_planetscale_password

   # Redis (from Upstash)
   REDIS_HOST=your_host.upstash.io
   REDIS_PORT=6379
   REDIS_PASSWORD=your_upstash_password

   # Elasticsearch (from Bonsai)
   ELASTICSEARCH_URL=https://user:pass@your_host.bonsaisearch.net:443
   ELASTICSEARCH_USERNAME=your_bonsai_user
   ELASTICSEARCH_PASSWORD=your_bonsai_password

   # CORS (will update after Vercel deployment)
   CORS_ORIGINS=https://*.vercel.app

   # JWT Secret (generate random 64+ char string)
   JWT_SECRET=YOUR_SUPER_SECRET_JWT_KEY_MIN_64_CHARACTERS

   # Cloudinary (get from https://cloudinary.com/)
   CLOUDINARY_CLOUD_NAME=your_cloud_name
   CLOUDINARY_API_KEY=your_api_key
   CLOUDINARY_API_SECRET=your_api_secret

   # Server Port
   SERVER_PORT=8080
   ```

   **🔐 Generate JWT Secret:**
   ```bash
   # Linux/Mac:
   openssl rand -base64 64

   # Windows PowerShell:
   [Convert]::ToBase64String((1..64 | ForEach-Object { Get-Random -Maximum 256 }))
   ```

6. **Create Web Service**
   - Click "Create Web Service"
   - Wait for build (~10-15 minutes first time)
   - Monitor logs for errors

7. **Save URL:**
   - Once deployed, copy URL: `https://shop-ease-core-api.onrender.com`
   - Test health endpoint:
     ```bash
     curl https://shop-ease-core-api.onrender.com/actuator/health
     ```

### Step 3.2: Deploy Notification Service to Render

1. **New Web Service:**
   - Dashboard → "New +" → "Web Service"
   - Same repository

2. **Configure:**
   ```
   Name: shop-ease-notifications
   Region: Same as Core API
   Branch: main
   Root Directory: e-commerce-BE
   Runtime: Docker
   Dockerfile Path: Dockerfile.notification
   Instance Type: Free
   ```

3. **Environment Variables:**
   ```bash
   DATABASE_URL=<same as core>
   DB_USERNAME=<same as core>
   DB_PASSWORD=<same as core>
   CORS_ORIGINS=https://*.vercel.app
   SERVER_PORT=8888
   ```

4. **Create and Deploy**
   - Wait for build
   - Save URL: `https://shop-ease-notifications.onrender.com`

### Step 3.3: Deploy Chatbot to Render

1. **New Web Service:**
   - Dashboard → "New +" → "Web Service"
   - Same repository

2. **Configure:**
   ```
   Name: shop-ease-chatbot
   Region: Same as others
   Branch: main
   Root Directory: ChatbotSupport
   Runtime: Docker
   Instance Type: Free
   ```

3. **Environment Variables:**
   ```bash
   # Database (same as backend)
   DB_HOST=your_planetscale_host.connect.psdb.cloud
   DB_PORT=3306
   DB_NAME=shop-ease-db
   DB_USER=your_planetscale_user
   DB_PASSWORD=your_planetscale_password

   # OpenAI (get from https://platform.openai.com/api-keys)
   OPENAI_API_KEY=sk-your-openai-api-key

   # Flask
   FLASK_PORT=5000
   FLASK_ENV=production
   FLASK_DEBUG=False
   ```

4. **Create and Deploy**
   - Wait for build
   - Save URL: `https://shop-ease-chatbot.onrender.com`
   - Test:
     ```bash
     curl https://shop-ease-chatbot.onrender.com/health
     ```

---

## Phase 4: Frontend Deployment

### Step 4.1: Update vercel.json

Already updated! File at: `shop-ease/vercel.json`

Update the URLs with your actual Render URLs:

```json
{
  "env": {
    "VITE_USE_API_GATEWAY": "true",
    "VITE_API_GATEWAY_URL": "https://shop-ease-core-api.onrender.com",
    "VITE_WS_NOTIFICATION_URL": "wss://shop-ease-notifications.onrender.com/ws-notifications",
    "VITE_CHATBOT_URL": "https://shop-ease-chatbot.onrender.com"
  }
}
```

**Commit changes:**
```bash
git add shop-ease/vercel.json
git commit -m "Update vercel.json with production URLs"
git push origin main
```

### Step 4.2: Deploy to Vercel

1. **Go to Vercel:** https://vercel.com/
2. **Sign up** with GitHub
3. **Import Project:**
   - Click "Add New..." → "Project"
   - Select your GitHub repository
   - Click "Import"

4. **Configure:**
   ```
   Framework Preset: Vite
   Root Directory: shop-ease
   Build Command: npm run build
   Output Directory: dist
   ```

5. **Environment Variables:**

   Click "Environment Variables" tab:

   ```bash
   VITE_USE_API_GATEWAY=true
   VITE_API_GATEWAY_URL=https://shop-ease-core-api.onrender.com
   VITE_WS_NOTIFICATION_URL=wss://shop-ease-notifications.onrender.com/ws-notifications
   VITE_CHATBOT_URL=https://shop-ease-chatbot.onrender.com
   ```

6. **Deploy:**
   - Click "Deploy"
   - Wait for build (~2-3 minutes)
   - Save Vercel URL: `https://shop-ease-XXXX.vercel.app`

### Step 4.3: Update Backend CORS

**Important:** Update CORS in Render to allow your Vercel domain.

1. **Go to Render Dashboard**
2. **Core API service** → Environment
   - Update `CORS_ORIGINS` to: `https://shop-ease-XXXX.vercel.app`
   - Click "Save Changes" (will auto-redeploy)

3. **Notification service** → Environment
   - Update `CORS_ORIGINS` to same value
   - Click "Save Changes"

---

## Phase 5: Testing

### Test Checklist

**Wait for cold start (~30-50 seconds on first load)**

1. **Frontend Access:**
   - [ ] Open Vercel URL in browser
   - [ ] Homepage loads correctly
   - [ ] Products display

2. **Authentication:**
   - [ ] User registration works
   - [ ] User login works
   - [ ] JWT token stored

3. **Product Features:**
   - [ ] Browse products
   - [ ] Search products (Elasticsearch)
   - [ ] Filter by category, size, color
   - [ ] View product details

4. **Cart & Checkout:**
   - [ ] Add to cart
   - [ ] Update quantity
   - [ ] Remove items
   - [ ] Checkout flow
   - [ ] Order created in database

5. **Notifications:**
   - [ ] WebSocket connects (check browser console)
   - [ ] Notifications display (bell icon)

6. **Chatbot:**
   - [ ] Chatbot responds (expect cold start delay)
   - [ ] Product search via chatbot

7. **Admin Panel:**
   - [ ] Login as admin
   - [ ] View dashboard
   - [ ] Manage products

### Performance Testing

**Expected Behavior:**

- **First load:** 30-50s (cold start on free tier)
- **Subsequent loads:** <2s (normal speed)
- **After 15 min idle:** Cold start again

**Monitor:**
- Render logs for errors
- Vercel analytics
- Browser Network tab
- Browser Console for errors

---

## Troubleshooting

### Issue: CORS Error

**Symptom:**
```
Access to XMLHttpRequest has been blocked by CORS policy
```

**Solution:**
1. Check `CORS_ORIGINS` in Render exactly matches Vercel URL
2. No trailing slash in URL
3. Redeploy backend after CORS change
4. Clear browser cache

### Issue: Database Connection Failed

**Symptom:**
```
Communications link failure
```

**Solution:**
1. Verify PlanetScale credentials
2. Check connection string includes `?sslMode=VERIFY_IDENTITY`
3. Test connection from local first:
   ```bash
   mysql -h HOST -u USER -pPASSWORD DATABASE
   ```

### Issue: WebSocket Not Connecting

**Symptom:**
```
WebSocket connection failed
```

**Solution:**
1. Use `wss://` not `ws://` in production
2. Check Notification service is running in Render
3. Verify URL in frontend env vars
4. Check browser console for exact error

### Issue: Redis Connection Error

**Symptom:**
```
Unable to connect to Redis
```

**Solution:**
1. Verify Upstash credentials
2. Check REDIS_HOST, REDIS_PORT, REDIS_PASSWORD
3. Test with:
   ```bash
   redis-cli -h HOST -p 6379 -a PASSWORD ping
   ```

### Issue: Elasticsearch Error

**Symptom:**
```
ElasticsearchStatusException
```

**Solution:**
1. Check Bonsai credentials
2. Verify version compatibility (8.x)
3. Monitor Bonsai storage usage (125MB limit)
4. Check Bonsai dashboard for errors

### Issue: Build Failed on Render

**Symptom:**
```
Build failed
```

**Solution:**
1. Check Render build logs
2. Verify Dockerfile syntax
3. Test Docker build locally:
   ```bash
   docker build -f Dockerfile.core -t test .
   ```
4. Ensure all dependencies in pom.xml

### Issue: Cold Start Too Slow

**Symptom:**
First request takes >60 seconds

**Solution (Optional):**
1. Setup UptimeRobot: https://uptimerobot.com/
2. Add monitors:
   - Core API: `/actuator/health` every 14 minutes
   - Notification: `/actuator/health` every 14 minutes
3. This keeps services warm

---

## Cost Breakdown

| Service | Platform | Plan | Cost |
|---------|----------|------|------|
| Frontend | Vercel | Hobby | $0 |
| Core API | Render | Free | $0 |
| Notification | Render | Free | $0 |
| Chatbot | Render | Free | $0 |
| Database | PlanetScale | Hobby | $0 |
| Redis | Upstash | Free | $0 |
| Elasticsearch | Bonsai | Sandbox | $0 |

**TOTAL: $0/month**

**Trade-off:** Cold start after 15 minutes of inactivity. Good for demo/portfolio.

---

## Next Steps

### Monitoring

1. **Setup UptimeRobot** (optional): https://uptimerobot.com/
   - Monitor uptime
   - Get alerts on downtime

2. **Monitor Usage:**
   - PlanetScale: Check storage usage (5GB limit)
   - Upstash: Check request count (10K/day limit)
   - Bonsai: Check storage (125MB limit)

### Security

1. **Rotate secrets quarterly:**
   - JWT_SECRET
   - Database passwords
   - API keys

2. **Enable 2FA** on all accounts:
   - GitHub
   - Vercel
   - Render
   - PlanetScale

### Backup

1. **Database backup:**
   ```bash
   # Monthly backup
   pscale database dump shop-ease-db main --output backup_$(date +%Y%m%d).sql
   ```

2. **Code backup:**
   - GitHub already backs up code
   - Consider private mirror repository

---

## Support

- **Deployment plan:** `C:\Users\PC\.claude\plans\wobbly-dreaming-hammock.md`
- **Environment templates:** `.env.example` files in each folder
- **Issues:** Check Render logs, Vercel logs, browser console

---

## Success! 🎉

Your Shop-Ease e-commerce application is now live and accessible from anywhere!

**Share your demo:**
- Frontend URL: `https://shop-ease-XXXX.vercel.app`
- Add to portfolio
- Share with recruiters
- Demo for university project

**Estimated Time:**
- Database setup: 30 minutes
- Backend deployment: 45 minutes
- Frontend deployment: 15 minutes
- Testing: 30 minutes
- **Total: ~2 hours**
