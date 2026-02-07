# Mobile PWA Testing Instructions

## ⚠️ Important: Two-Step Process Required

Due to localtunnel's IP verification, you need to follow these steps **in order**:

### Step 1: Verify Your IP with the Tunnel (DO THIS FIRST!)

1. **Open your mobile browser** (Chrome/Safari)
2. **Visit the tunnel URL directly**: https://long-monkeys-fail.loca.lt
3. **You'll see a password prompt** - Enter: `157.51.132.125`
4. **Click Submit/Continue**
5. You should see a message or the Django API page - this means your IP is now verified!

### Step 2: Use the PWA

1. **Now visit the Vercel URL**: https://crop-disease-detection-1rdb81xgc-sris-projects-e165a43b.vercel.app
2. **Login with**:
   - Email: `sri1@gmail.com`
   - Password: `Sri@123`
3. **The login should work now!**

### Step 3: Install as PWA

1. Once logged in, click the **browser menu** (⋮ or share icon)
2. Select **"Add to Home Screen"** or **"Install App"**
3. Give it a name and click **"Add"**
4. The app icon will appear on your home screen!

### Step 4: Test Features

1. **Detection**: Upload or use real-time camera detection
2. **Disease Info**: Click on detected diseases for Gemini AI info
3. **Text-to-Speech**: Listen to disease info in Tamil/English
4. **Map**: View outbreak locations with 5km filtering
5. **Report Outbreak**: Submit new outbreak reports

---

## 🔧 Troubleshooting

### Login Still Fails?
- Make sure you completed **Step 1** (tunnel IP verification) **BEFORE** trying to login
- Try clearing your browser cache/cookies
- Make sure both backend (Daphne) and tunnel are running

### Can't Install as PWA?
- PWA installation requires HTTPS (Vercel provides this ✅)
- Make sure you're using Chrome/Safari (not Firefox)
- Some browsers show "Add to Home Screen" in the share menu instead of browser menu

### Real-time Detection Not Working?
- Camera permissions must be granted
- Make sure you verified the tunnel IP (Step 1)
- Check that both Daphne server and tunnel are running

---

## 📝 Backend Status Check

**Daphne Server**: Should be running on `http://localhost:8000`
```powershell
# Check if running:
netstat -ano | Select-String ":8000"
```

**Localtunnel**: Should show `https://long-monkeys-fail.loca.lt`
```powershell
# Check tunnel status in terminal
```

**Password**: `157.51.132.125`

---

## 🎯 What You're Testing

- ✅ PWA installation on mobile
- ✅ Camera access for real-time detection
- ✅ YOLOv8 disease detection via WebSocket
- ✅ Gemini AI information retrieval
- ✅ gTTS text-to-speech in Tamil/English
- ✅ Leaflet map with 5km radius filtering
- ✅ Outbreak reporting functionality
- ✅ Offline capability (service worker)

Good luck! 🚀
