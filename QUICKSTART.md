# Quick Start Guide

## 📦 Complete Project Setup

Your Crop Disease Detection PWA has been successfully generated! Here's what you have:

### ✅ What's Created:

**Backend (Django)**
- ✓ User authentication with JWT
- ✓ Detection models and API endpoints
- ✓ WebSocket support for real-time detection
- ✓ Outbreak tracking system
- ✓ Google Gemini integration for disease info
- ✓ Cloudinary integration for image storage

**Frontend (React PWA)**
- ✓ Progressive Web App with offline support
- ✓ Multilingual (English & Tamil)
- ✓ Real-time camera detection
- ✓ Image upload detection
- ✓ Detection history
- ✓ Interactive outbreak map
- ✓ User profile management

---

## 🚀 Quick Setup (3 Steps)

### Step 1: Configure Environment Variables

1. Edit `backend/.env`:
```powershell
cd backend
notepad .env
```

**Required Configuration:**
```
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
GEMINI_API_KEY=your_gemini_api_key
```

### Step 2: Add Your YOLO Model

1. Place your trained YOLO model file in `backend/ml_models/`
   - Example: `crop_disease_model.pt` or `crop_disease_model.onnx`

2. Update `backend/detection/utils.py` (lines 30-35) to load your model:

**For PyTorch (.pt):**
```python
from ultralytics import YOLO
self.model = YOLO(self.model_path)
```

**For ONNX:**
```python
import onnxruntime
self.model = onnxruntime.InferenceSession(self.model_path)
```

3. Update the detection logic (lines 65-85) to match your model's output

### Step 3: Install & Run

**Option A: Automated Setup (Recommended)**
```powershell
# Setup Backend
.\setup-backend.ps1

# Setup Frontend (in new terminal)
.\setup-frontend.ps1

# Start both servers
.\start.ps1
```

**Option B: Manual Setup**

**Backend:**
```powershell
cd backend
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
python manage.py migrate
python manage.py createsuperuser  # Optional
daphne -b 0.0.0.0 -p 8000 crop_disease_project.asgi:application
```

**Frontend:**
```powershell
cd frontend
npm install
npm start
```

---

## 🌐 Access Your App

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:8000/api
- **Admin Panel:** http://localhost:8000/admin

---

## 📱 Testing the PWA

1. Open http://localhost:3000 in Chrome/Edge
2. Click the install icon in the address bar
3. The app will be installed as a standalone application

---

## ⚠️ Important Notes

### Before First Run:

1. **Get API Keys:**
   - Cloudinary: https://cloudinary.com/ (free tier available)
   - Google Gemini: https://makersuite.google.com/app/apikey

2. **YOLO Model:**
   - The app includes a placeholder detector in `backend/detection/utils.py`
   - You MUST replace it with your actual model implementation
   - Supported formats: PyTorch (.pt) or ONNX (.onnx)

3. **Database:**
   - Default: SQLite (good for development)
   - Production: Use PostgreSQL (configure in .env)

### Common Issues:

**"Import error" in backend:**
- Make sure virtual environment is activated
- Run: `pip install -r requirements.txt`

**"Cannot connect to backend" in frontend:**
- Check if backend is running on port 8000
- Verify `REACT_APP_API_URL` in `frontend/.env`

**Camera not working:**
- Use HTTPS or localhost
- Grant camera permissions in browser

**WebSocket connection failed:**
- Use `daphne` instead of `python manage.py runserver`
- Check firewall settings

---

## 📚 Project Structure

```
Tarp2/
├── backend/              # Django backend
│   ├── venv/            # ✓ Virtual environment (created)
│   ├── users/           # User management
│   ├── detection/       # Detection & outbreak
│   ├── ml_models/       # ⚠️ Add your YOLO model here
│   └── .env             # ⚠️ Configure your credentials
│
├── frontend/            # React PWA
│   ├── src/
│   │   ├── pages/      # Main pages
│   │   ├── components/ # Reusable components
│   │   ├── services/   # API integration
│   │   └── locales/    # Translations (EN/TA)
│   └── .env            # API URLs
│
├── README.md           # Full documentation
├── setup-backend.ps1   # Automated backend setup
├── setup-frontend.ps1  # Automated frontend setup
└── start.ps1          # Start both servers
```

---

## 🎯 Next Steps

1. ✅ Virtual environment created
2. ⏭️ Configure `.env` files
3. ⏭️ Add your YOLO model
4. ⏭️ Run setup scripts
5. ⏭️ Test the application

---

## 📖 Full Documentation

See `README.md` for:
- Complete API documentation
- Detailed deployment guide
- Security best practices
- Troubleshooting guide

---

## 🤝 Need Help?

- Check `README.md` for detailed documentation
- Review code comments in each file
- Check Django admin at http://localhost:8000/admin

**Happy Coding! 🚀**
