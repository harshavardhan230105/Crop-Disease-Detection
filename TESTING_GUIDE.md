# 🧪 Testing Guide - Crop Disease Detection PWA

## ✅ Current Status

### Servers Running:
- **Backend:** http://localhost:8000 ✓
- **Frontend:** http://localhost:3000 ✓
- **Admin Panel:** http://localhost:8000/admin/ ✓

### Test Account:
- **Email:** sri12@gmail.com
- **Password:** [your password]

---

## 📋 Testing Checklist

### 1. Authentication Testing

#### Registration (New User)
- [ ] Go to http://localhost:3000
- [ ] Click "Sign Up" or navigate to register page
- [ ] Enter name, email, and password
- [ ] Verify successful registration
- [ ] Check auto-login after registration

#### Login (Existing User)
- [ ] Go to http://localhost:3000/login
- [ ] Enter email and password
- [ ] Verify successful login
- [ ] Check JWT token is stored
- [ ] Verify redirect to home page

#### Profile Management
- [ ] Navigate to Profile page (bottom nav)
- [ ] Update name and location
- [ ] Save changes
- [ ] Verify updates persist after refresh

---

### 2. Language Toggle Testing

#### Home Page Language Switch
- [ ] Check language toggle in top-right corner of home page
- [ ] Click "EN" button - verify English text
- [ ] Click "த" button - verify Tamil text
- [ ] Verify all UI elements translate correctly
- [ ] Check language persists after page refresh

#### Profile Page Language Switch
- [ ] Navigate to Profile page
- [ ] Use language selector
- [ ] Verify both pages update simultaneously
- [ ] Check localStorage stores preference

---

### 3. Detection Features Testing

#### Image Upload Detection
⚠️ **Note:** YOLO model returns placeholder data until you add your actual model

- [ ] Click "Upload Image" button on home page
- [ ] Select a crop disease image
- [ ] Verify upload progress indicator
- [ ] Check detection results modal appears
- [ ] Verify disease name is displayed
- [ ] Verify confidence score is shown

#### Disease Information (Gemini AI)
⚠️ **Requires Gemini API key in .env file**

- [ ] After detection, click "Get Symptoms & Remedies"
- [ ] Verify loading state
- [ ] Check detailed disease info appears
- [ ] Verify info includes:
  - Disease description
  - Symptoms
  - Organic remedies
  - Chemical remedies
  - Prevention tips

#### Real-time Camera Detection
⚠️ **Requires camera permission and YOLO model**

- [ ] Click "Real-time Scan" on home page
- [ ] Allow camera access when prompted
- [ ] Verify camera feed appears
- [ ] Check detection overlay displays
- [ ] Verify real-time updates (1 second intervals)
- [ ] Click "Stop Camera" to end session

---

### 4. Detection History Testing

- [ ] Navigate to History page (bottom nav)
- [ ] Verify all past detections are listed
- [ ] Check thumbnail images load correctly
- [ ] Click on a detection record
- [ ] Verify detail modal shows:
  - Full-size image
  - Disease name
  - Detection timestamp
  - Confidence score
  - Saved Gemini response (if available)

---

### 5. Outbreak Map Testing

#### View Outbreaks
- [ ] Navigate to Map page (bottom nav)
- [ ] Verify map loads correctly
- [ ] Check markers for reported outbreaks
- [ ] Click on a marker
- [ ] Verify popup shows disease name and date
- [ ] Check red circles around outbreak areas

#### Report Outbreak
- [ ] Click "Report Outbreak" button
- [ ] Fill in disease name
- [ ] Click "My Location" to auto-fill coordinates
- [ ] Or manually enter latitude/longitude
- [ ] Submit the report
- [ ] Verify success message
- [ ] Check new marker appears on map

---

### 6. PWA Installation Testing

#### Desktop Installation
- [ ] Open http://localhost:3000 in Chrome/Edge
- [ ] Look for install icon in address bar
- [ ] Click install
- [ ] Verify app opens as standalone window
- [ ] Check app icon in taskbar/applications

#### Mobile Installation (If testing on phone)
- [ ] Open http://[your-ip]:3000 on mobile
- [ ] Tap "Add to Home Screen" from browser menu
- [ ] Verify app icon on home screen
- [ ] Open app from home screen
- [ ] Check full-screen experience

---

### 7. Offline Functionality Testing

- [ ] Load the app online
- [ ] Turn off internet/backend server
- [ ] Navigate between pages
- [ ] Check cached pages still work
- [ ] Verify service worker is active
- [ ] Turn internet back on
- [ ] Check app syncs new data

---

### 8. Responsive Design Testing

#### Desktop View (>768px)
- [ ] Check layout on large screen
- [ ] Verify all elements are visible
- [ ] Test navigation
- [ ] Check modal sizes

#### Tablet View (768px)
- [ ] Resize browser to tablet width
- [ ] Verify responsive grid layouts
- [ ] Check bottom navigation
- [ ] Test image sizes

#### Mobile View (<768px)
- [ ] Resize to mobile width
- [ ] Verify compact layouts
- [ ] Check touch-friendly buttons
- [ ] Test camera on mobile

---

### 9. API Integration Testing

#### Backend API Endpoints
Test using browser DevTools Network tab or directly:

**Authentication:**
- [ ] POST `/api/auth/users/` - Register
- [ ] POST `/api/auth/jwt/create/` - Login
- [ ] POST `/api/auth/jwt/refresh/` - Refresh token
- [ ] GET `/api/profile/` - Get profile

**Detection:**
- [ ] POST `/api/detections/upload/` - Upload image
- [ ] POST `/api/detections/get_disease_info/` - Get AI info
- [ ] GET `/api/detections/` - Get history

**Outbreak:**
- [ ] POST `/api/outbreaks/` - Report outbreak
- [ ] GET `/api/outbreaks/recent/` - Get recent

---

### 10. Admin Panel Testing

- [ ] Go to http://localhost:8000/admin/
- [ ] Login with superuser credentials
- [ ] Verify models are registered:
  - Users
  - Detection Records
  - Outbreak Reports
- [ ] Add/edit/delete test records
- [ ] Check data syncs with frontend

---

## ⚠️ Known Limitations (To Fix Before Production)

### 1. YOLO Model Not Implemented
**Status:** Placeholder returns dummy data
**Location:** `backend/detection/utils.py`
**Action Required:**
- Add your trained YOLO model to `backend/ml_models/`
- Uncomment and configure model loading (lines 30-35)
- Implement actual detection logic (lines 65-85)

### 2. Missing API Keys
**Status:** Features won't work without keys
**Action Required:**
- Edit `backend/.env`
- Add Cloudinary credentials
- Add Google Gemini API key

### 3. WebSocket Real-time Detection
**Status:** WebSocket connection works, but YOLO model needed
**Action Required:**
- Implement YOLO model first
- Test with actual model inference

---

## 🐛 Common Issues & Solutions

### Issue: "Cannot connect to backend"
**Solution:** 
- Check backend is running on port 8000
- Verify `REACT_APP_API_URL` in `frontend/.env`

### Issue: Camera not working
**Solution:**
- Use HTTPS or localhost only
- Grant camera permissions in browser
- Check camera is not used by another app

### Issue: Map not loading
**Solution:**
- Check internet connection (map tiles from OSM)
- Verify Leaflet CSS is loaded
- Check browser console for errors

### Issue: Language not persisting
**Solution:**
- Check localStorage in DevTools
- Clear browser cache and retry

---

## 📊 Performance Testing

### Load Testing
- [ ] Test with 10+ detection records
- [ ] Upload multiple images rapidly
- [ ] Check memory usage in DevTools
- [ ] Verify no memory leaks

### Network Testing
- [ ] Test on slow 3G connection
- [ ] Check image optimization
- [ ] Verify loading states appear
- [ ] Test offline mode

---

## ✅ Production Readiness Checklist

Before deploying to production:

- [ ] Add real YOLO model
- [ ] Configure all API keys in .env
- [ ] Set DEBUG=False in Django
- [ ] Change Django SECRET_KEY
- [ ] Configure PostgreSQL database
- [ ] Set up HTTPS for both frontend/backend
- [ ] Configure CORS for production domain
- [ ] Test on multiple devices
- [ ] Test all features end-to-end
- [ ] Optimize images and assets
- [ ] Run `npm run build` for production
- [ ] Set up proper error logging
- [ ] Configure analytics (optional)

---

## 🎯 Next Steps

1. **Test all features above** ✓
2. **Add your YOLO model** ⏭️
3. **Configure API keys** ⏭️
4. **Deploy to production** ⏭️

---

## 📞 Need Help?

- Check browser console for errors
- Check Django logs in terminal
- Review API responses in DevTools Network tab
- Check database at http://localhost:8000/admin/

**Happy Testing! 🚀**
