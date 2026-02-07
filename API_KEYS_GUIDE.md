# 🔑 API Keys Setup Guide

## Required API Keys for Crop Disease Detection App

---

## 1. 🤖 Google Gemini API Key (For Disease Information)

### What it does:
- Provides detailed disease information (symptoms, remedies, prevention)
- Powers the "Get Symptoms & Remedies" button after detection

### How to get it:

#### Step 1: Go to Google AI Studio
🔗 **URL:** https://aistudio.google.com/app/apikey

#### Step 2: Sign in with Google Account
- Use your existing Google account
- Accept terms of service if prompted

#### Step 3: Create API Key
1. Click **"Get API key"** or **"Create API key"**
2. Choose **"Create API key in new project"** (easiest option)
3. Copy the generated API key (starts with `AIza...`)

#### Step 4: Add to `.env` file
```env
GEMINI_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
```

**⚠️ Important:**
- Keep this key secret
- Free tier: 60 requests per minute
- Enough for testing and demo purposes

---

## 2. ☁️ Cloudinary API Keys (For Image Storage)

### What it does:
- Uploads and stores crop disease images in the cloud
- Provides CDN URLs for fast image loading
- **Note:** Currently the app works WITHOUT Cloudinary (saves locally)

### How to get it (Optional):

#### Step 1: Go to Cloudinary
🔗 **URL:** https://cloudinary.com/users/register/free

#### Step 2: Sign Up
- Click **"Sign up for free"**
- Enter email, password, or sign up with Google/GitHub
- Verify your email

#### Step 3: Get Your Credentials
1. After login, go to **Dashboard**
2. Find **"Account Details"** section
3. Copy these three values:
   - **Cloud Name**
   - **API Key**
   - **API Secret**

#### Step 4: Add to `.env` file
```env
CLOUDINARY_CLOUD_NAME=your_cloud_name_here
CLOUDINARY_API_KEY=123456789012345
CLOUDINARY_API_SECRET=abcdefghijklmnopqrstuvwxyz123456
```

**⚠️ Note:**
- Free tier: 25 GB storage, 25 GB bandwidth/month
- **Currently optional** - app saves images locally if not configured

---

## 📝 Complete `.env` File Template

Create/edit `backend/.env` with:

```env
# Django Settings
DEBUG=True
SECRET_KEY=your-django-secret-key-change-in-production

# Database (using SQLite for development)
DATABASE_URL=sqlite:///db.sqlite3

# Google Gemini API (Required for disease info)
GEMINI_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

# Cloudinary (Optional - app works without it)
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=123456789012345
CLOUDINARY_API_SECRET=abcdefghijklmnopqrstuvwxyz123456
```

---

## 🚀 Quick Start (Minimum Setup)

### For Testing RIGHT NOW:

You **only need** the **Gemini API key** to get started!

1. **Get Gemini API:**
   - Visit: https://aistudio.google.com/app/apikey
   - Sign in with Google
   - Click "Create API key"
   - Copy the key

2. **Create/Edit `.env` file:**
   ```powershell
   cd C:\Users\SRIKANTH\OneDrive\Documents\Tarp2\backend
   notepad .env
   ```

3. **Add this (replace with your actual key):**
   ```env
   DEBUG=True
   GEMINI_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
   ```

4. **Save and restart backend server**

---

## ✅ What Works WITHOUT API Keys:

- ✅ User authentication (login/register)
- ✅ **YOLO disease detection** (this works!)
- ✅ Image upload (saved locally)
- ✅ Detection history
- ✅ Language toggle (EN/த)
- ✅ Outbreak map
- ✅ PWA installation

## ⚠️ What NEEDS Gemini API Key:

- ❌ "Get Symptoms & Remedies" button
- ❌ Detailed disease information
- ❌ Treatment recommendations

---

## 🔧 Troubleshooting

### Gemini API Issues:

**Error: "API key not valid"**
- Check for typos in `.env` file
- Ensure no spaces around the `=` sign
- Make sure key starts with `AIza`

**Error: "Quota exceeded"**
- Free tier limit: 60 requests/minute
- Wait a minute and try again
- Or upgrade to paid tier

**Error: "API key not found"**
- Ensure `.env` file is in `backend/` folder
- Restart Django server after adding key
- Check file is named exactly `.env` (not `.env.txt`)

### Cloudinary Issues:

**Not needed for basic functionality!**
- App automatically saves images locally if Cloudinary not configured
- Only set up Cloudinary if you want cloud storage

---

## 📊 API Usage Limits (Free Tier)

### Google Gemini:
- ✅ 60 requests per minute
- ✅ 1,500 requests per day
- ✅ Free forever

### Cloudinary:
- ✅ 25 GB storage
- ✅ 25 GB bandwidth/month
- ✅ 25,000 transformations/month
- ✅ Free forever (with limits)

---

## 🎯 Recommended Setup Order:

1. **First:** Get Gemini API key (5 minutes)
2. **Test:** Detection should now return disease info
3. **Later:** Set up Cloudinary if you want cloud storage (optional)

---

## 🔗 Quick Links:

- **Gemini API:** https://aistudio.google.com/app/apikey
- **Cloudinary Signup:** https://cloudinary.com/users/register/free
- **Gemini Pricing:** https://ai.google.dev/pricing
- **Cloudinary Pricing:** https://cloudinary.com/pricing

---

**Need help?** Just ask! I can guide you through the process step by step. 🚀
