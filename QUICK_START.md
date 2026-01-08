# ⚡ Quick Start - Deploy in 30 Minutes

Fast track deployment guide. Follow these steps in order.

## Before You Start

Have these ready:
- [ ] GitHub account logged in
- [ ] Cloudinary account (for image uploads)
- [ ] OpenAI API key (for chatbot)

## Step 1: Export Database (2 minutes)

```bash
# Windows: Double-click this file
export-database.bat

# Or run manually:
cd C:\Users\PC\OneDrive\Desktop\doantotnghiep
mysqldump -u root -pdm17102002 ecommerce > ecommerce_backup.sql
```

Save the `ecommerce_backup.sql` file!

## Step 2: Push to GitHub (3 minutes)

```bash
cd C:\Users\PC\OneDrive\Desktop\doantotnghiep

# Create .gitignore
echo node_modules/ > .gitignore
echo target/ >> .gitignore
echo .env >> .gitignore

# Commit all changes
git add .
git commit -m "Ready for deployment"

# Create repo on GitHub: https://github.com/new
# Then push:
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git branch -M main
git push -u origin main
```

## Step 3: Setup Databases (10 minutes)

### PlanetScale MySQL
1. Go to https://planetscale.com/ → Sign up
2. Create database: `shop-ease-db` (Hobby plan - Free)
3. Click "Connect" → Copy credentials
4. Import data:
   ```bash
   mysql -h YOUR_HOST -u YOUR_USER -pYOUR_PASSWORD shop-ease-db < ecommerce_backup.sql
   ```

### Upstash Redis
1. Go to https://upstash.com/ → Sign up
2. Create database: `shop-ease-cache` (Regional - Free)
3. Copy: Host, Port, Password

### Bonsai Elasticsearch
1. Go to https://bonsai.io/signup → Sign up
2. Create cluster: `shop-ease-search` (Sandbox - Free, v8.x)
3. Copy: URL, Username, Password

## Step 4: Deploy Backend (10 minutes)

### Render Setup
1. Go to https://render.com/ → Sign up with GitHub
2. Click "New +" → "Web Service"
3. Select your GitHub repo

### Core API Service
```
Name: shop-ease-core-api
Runtime: Docker
Dockerfile Path: e-commerce-BE/Dockerfile.core
Instance: Free
```

**Environment Variables** (click Advanced → Add):
```bash
DATABASE_URL=jdbc:mysql://YOUR_PLANETSCALE_HOST/shop-ease-db?sslMode=VERIFY_IDENTITY
DB_USERNAME=your_planetscale_user
DB_PASSWORD=your_planetscale_password
REDIS_HOST=your_upstash_host
REDIS_PORT=6379
REDIS_PASSWORD=your_upstash_password
ELASTICSEARCH_URL=https://user:pass@your_bonsai_host:443
ELASTICSEARCH_USERNAME=your_bonsai_user
ELASTICSEARCH_PASSWORD=your_bonsai_password
CORS_ORIGINS=https://*.vercel.app
JWT_SECRET=GENERATE_RANDOM_64_CHARS_HERE
CLOUDINARY_CLOUD_NAME=your_cloudinary_name
CLOUDINARY_API_KEY=your_cloudinary_key
CLOUDINARY_API_SECRET=your_cloudinary_secret
SERVER_PORT=8080
```

**Generate JWT Secret:**
```bash
# PowerShell:
[Convert]::ToBase64String((1..64 | ForEach-Object { Get-Random -Maximum 256 }))
```

Click "Create Web Service" → Wait 10 minutes for build

### Notification Service
New Web Service:
```
Name: shop-ease-notifications
Runtime: Docker
Dockerfile Path: e-commerce-BE/Dockerfile.notification
Instance: Free
```

Environment:
```bash
DATABASE_URL=<same as core>
DB_USERNAME=<same as core>
DB_PASSWORD=<same as core>
CORS_ORIGINS=https://*.vercel.app
SERVER_PORT=8888
```

### Chatbot Service
New Web Service:
```
Name: shop-ease-chatbot
Runtime: Docker
Root Directory: ChatbotSupport
Instance: Free
```

Environment:
```bash
DB_HOST=your_planetscale_host
DB_PORT=3306
DB_NAME=shop-ease-db
DB_USER=your_planetscale_user
DB_PASSWORD=your_planetscale_password
OPENAI_API_KEY=sk-YOUR_OPENAI_KEY
FLASK_PORT=5000
FLASK_ENV=production
FLASK_DEBUG=False
```

**Save all 3 URLs!**

## Step 5: Deploy Frontend (5 minutes)

1. Go to https://vercel.com/ → Sign up with GitHub
2. Click "Add New..." → "Project"
3. Select your GitHub repo
4. Configure:
   ```
   Framework: Vite
   Root Directory: shop-ease
   ```

5. Environment Variables:
   ```bash
   VITE_USE_API_GATEWAY=true
   VITE_API_GATEWAY_URL=https://shop-ease-core-api.onrender.com
   VITE_WS_NOTIFICATION_URL=wss://shop-ease-notifications.onrender.com/ws-notifications
   VITE_CHATBOT_URL=https://shop-ease-chatbot.onrender.com
   ```

6. Click "Deploy" → Wait 2 minutes

7. **IMPORTANT:** Update backend CORS
   - Copy your Vercel URL: `https://shop-ease-XXXX.vercel.app`
   - Go to Render → Core API → Environment
   - Update `CORS_ORIGINS` to your exact Vercel URL
   - Repeat for Notification service

## Step 6: Test! (5 minutes)

1. Open Vercel URL (wait 30-50s for cold start)
2. Test checklist:
   - [ ] Homepage loads
   - [ ] Register new user
   - [ ] Login works
   - [ ] Browse products
   - [ ] Add to cart
   - [ ] Chatbot responds (cold start expected)

## ✅ Done!

**Your app is live!** 🎉

**URLs:**
- Frontend: `https://shop-ease-XXXX.vercel.app`
- Backend: `https://shop-ease-core-api.onrender.com`

**Next:**
- Add URLs to your resume
- Share with professor
- Add to portfolio

## 🆘 Quick Troubleshooting

### CORS Error
→ Update `CORS_ORIGINS` in Render with exact Vercel URL

### Database Connection Failed
→ Check PlanetScale credentials, include `?sslMode=VERIFY_IDENTITY`

### Build Failed on Render
→ Check build logs, verify Dockerfile path

### WebSocket Not Working
→ Use `wss://` not `ws://`, verify Notification service running

## 📚 Need More Help?

- Detailed guide: `DEPLOYMENT_GUIDE.md`
- Checklist: `DEPLOYMENT_CHECKLIST.md`
- Full plan: `.claude/plans/wobbly-dreaming-hammock.md`

---

**Total Time: ~30 minutes** (first deployment)
