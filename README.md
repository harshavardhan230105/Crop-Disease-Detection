# 🌿 Crop Disease Detection PWA# Crop Disease Detection - Progressive Web App



A Progressive Web Application for detecting crop diseases using **YOLOv8 AI model**, with Django REST backend and React frontend.A comprehensive PWA for detecting crop diseases using AI, with features for real-time scanning, disease information retrieval, detection history, and outbreak mapping.



---## 🌟 Features



## ✨ Features### Backend (Django)

- **User Management**: JWT-based authentication with Djoser

- 🔐 **User Authentication** - JWT-based login/register- **Disease Detection**: YOLO-based image analysis

- 📸 **Real-time Detection** - Camera-based disease detection- **AI Information**: Google Gemini API integration for disease details

- 📤 **Image Upload** - Upload and analyze crop images- **Real-time Detection**: WebSocket support for live camera feed analysis

- 🤖 **AI-Powered** - YOLOv8 for detection + Google Gemini for disease info- **Outbreak Tracking**: Geographic mapping of disease reports

- 🗺️ **Outbreak Mapping** - Track and report disease outbreaks- **History Management**: Store and retrieve past detections

- 📊 **Detection History** - View all past detections

- 🌐 **Bilingual** - English and Tamil support (த)### Frontend (React PWA)

- 📱 **PWA** - Installable on desktop and mobile- **Progressive Web App**: Installable on desktop and mobile

- 🔄 **Offline Support** - Service worker for offline functionality- **Multilingual**: English and Tamil support (i18n)

- **Real-time Scanning**: Live camera feed with detection overlay

---- **Image Upload**: Analyze images from device storage

- **Interactive Map**: Outbreak visualization with Leaflet

## 🎯 Model Information- **Offline Support**: Service worker for offline functionality

- **Responsive Design**: Mobile-first approach

**Source:** https://huggingface.co/spaces/vishwa45/plant_disease_detection  

**Type:** YOLOv8 trained on plant disease dataset  ## 📋 Prerequisites

**File:** `backend/ml_models/best.pt` (21.5 MB)  

**Status:** ✅ Downloaded and integrated### Backend

- Python 3.8+

---- PostgreSQL (for production) or SQLite (for development)

- Cloudinary account

## 🚀 Quick Start Guide- Google Gemini API key

- Pre-trained YOLO model (.pt or .onnx file)

### **Option 1: Using PowerShell Scripts (Recommended)**

### Frontend

#### 1. Start Backend Server- Node.js 14+

Open PowerShell in project root:- npm or yarn

```powershell

cd C:\Users\Praveenraj\OneDrive\Documents\Tarp2## 🚀 Installation

.\start_backend.ps1

```### Backend Setup



#### 2. Start Frontend Server (New Terminal)1. **Navigate to backend directory**:

Open **another** PowerShell window:```powershell

```powershellcd backend

cd C:\Users\Praveenraj\OneDrive\Documents\Tarp2```

.\start_frontend.ps1

```2. **Create and activate virtual environment**:

```powershell

### **Option 2: Manual Commands**python -m venv venv

.\venv\Scripts\Activate.ps1

#### Backend (Terminal 1):```

```powershell

cd C:\Users\Praveenraj\OneDrive\Documents\Tarp2\backend3. **Install dependencies**:

..\venv\Scripts\python.exe manage.py runserver 0.0.0.0:8000```powershell

```pip install -r requirements.txt

```

#### Frontend (Terminal 2):

```powershell4. **Setup environment variables**:

cd C:\Users\Praveenraj\OneDrive\Documents\Tarp2\frontend   - Copy `.env.example` to `.env`

npm start   - Fill in your credentials:

``````powershell

copy .env.example .env

---```



## 🌐 Access the ApplicationEdit `.env` with:

- Django secret key

- **Frontend:** http://localhost:3000- Database credentials (PostgreSQL) or use SQLite for development

- **Backend API:** http://localhost:8000/api/- Cloudinary credentials

- **Admin Panel:** http://localhost:8000/admin/- Gemini API key

- YOLO model path

### 🔑 Test Account

- **Email:** praveenraj@gmail.com5. **Create ml_models directory and add your YOLO model**:

- **Password:** [your password]```powershell

mkdir ml_models

---# Copy your YOLO model file (e.g., crop_disease_model.pt) to ml_models/

```

## 📦 What's Already Done

6. **Run migrations**:

✅ Complete Django backend with REST API  ```powershell

✅ React frontend with PWA features  python manage.py makemigrations

✅ **YOLOv8 model downloaded** (21.5 MB)  python manage.py migrate

✅ **Detection logic integrated** in `backend/detection/utils.py`  ```

✅ Virtual environment created  

✅ All dependencies installed  7. **Create superuser** (optional):

✅ Database migrations applied  ```powershell

✅ Superuser created  python manage.py createsuperuser

✅ Language toggle on home page (EN/த)  ```

✅ Startup scripts created  

8. **Run development server**:

---```powershell

# For HTTP

## 🧪 Testingpython manage.py runserver



See [TESTING_GUIDE.md](./TESTING_GUIDE.md) for comprehensive testing checklist.# For WebSocket support (recommended)

daphne -b 0.0.0.0 -p 8000 crop_disease_project.asgi:application

### Quick Test:```

1. ✅ Open http://localhost:3000

2. ✅ Login with test account### Frontend Setup

3. ✅ Test language toggle (EN/த) in top-right corner

4. ✅ Upload a crop disease image1. **Navigate to frontend directory**:

5. ✅ View real detection results from YOLO model```powershell

6. ✅ Click "Get Symptoms & Remedies" (requires Gemini API key)cd ..\frontend

7. ✅ Check history page (bottom nav)```

8. ✅ View outbreak map (bottom nav)

2. **Install dependencies**:

---```powershell

npm install

## 🔬 How Detection Works```



1. **User uploads image** → Frontend sends to `/api/detections/upload/`3. **Configure environment**:

2. **Backend receives image** → Saves to Cloudinary   - The `.env` file is already created with default values

3. **YOLO model processes** → `YOLODetector.detect()` runs YOLOv8   - Update if your backend runs on a different URL

4. **Returns detection results** → Disease name, confidence, bounding boxes

5. **User requests info** → Calls Gemini API for symptoms/remedies4. **Run development server**:

6. **Frontend displays** → Shows results with disease information```powershell

npm start

### Code Flow:```

```

frontend/src/pages/HomePage.js (upload)The app will open at `http://localhost:3000`

    ↓

backend/detection/views.py (DetectionViewSet.upload)5. **Build for production**:

    ↓```powershell

backend/detection/utils.py (YOLODetector.detect)npm run build

    ↓```

YOLOv8 model inference (best.pt)

    ↓## 📁 Project Structure

Returns disease name + confidence

``````

Tarp2/

---├── backend/

│   ├── crop_disease_project/     # Django project settings

## ⚙️ Configuration (Optional)│   │   ├── settings.py

│   │   ├── urls.py

### Backend Environment Variables│   │   ├── asgi.py

│   │   └── wsgi.py

Create `backend/.env` for additional features:│   ├── users/                    # User management app

│   │   ├── models.py

```env│   │   ├── serializers.py

DEBUG=True│   │   ├── views.py

SECRET_KEY=your-django-secret-key│   │   └── urls.py

│   ├── detection/                # Detection app

# Google Gemini API (for disease information)│   │   ├── models.py

GEMINI_API_KEY=your_gemini_api_key_here│   │   ├── serializers.py

│   │   ├── views.py

# Cloudinary (for image uploads)│   │   ├── urls.py

CLOUDINARY_CLOUD_NAME=your_cloud_name│   │   ├── utils.py              # YOLO detector

CLOUDINARY_API_KEY=your_api_key│   │   ├── consumers.py          # WebSocket consumer

CLOUDINARY_API_SECRET=your_api_secret│   │   └── routing.py

```│   ├── ml_models/                # Your YOLO model files

│   ├── requirements.txt

### Frontend Environment Variables│   ├── .env.example

│   └── manage.py

Create `frontend/.env`:│

└── frontend/

```env    ├── public/

REACT_APP_API_URL=http://localhost:8000    │   ├── manifest.json         # PWA manifest

```    │   └── index.html

    ├── src/

---    │   ├── components/           # Reusable components

    │   │   └── BottomNav.js

## 📁 Key Files    │   ├── contexts/             # React contexts

    │   │   └── AuthContext.js

### Backend:    │   ├── pages/                # Main pages

- `backend/detection/utils.py` - **YOLODetector class** ✅ Updated    │   │   ├── HomePage.js       # Detection page

- `backend/ml_models/best.pt` - **YOLOv8 model** ✅ Downloaded    │   │   ├── HistoryPage.js

- `backend/detection/views.py` - API endpoints    │   │   ├── MapPage.js

- `backend/download_model.py` - Model downloader script    │   │   ├── ProfilePage.js

    │   │   ├── LoginPage.js

### Frontend:    │   │   └── RegisterPage.js

- `frontend/src/pages/HomePage.js` - Main detection interface    │   ├── services/

- `frontend/src/components/LanguageToggle.js` - EN/த switcher    │   │   └── api.js            # API service

- `frontend/public/manifest.json` - PWA configuration    │   ├── locales/              # i18n translations

- `frontend/public/service-worker.js` - Offline support    │   │   ├── en.json

    │   │   └── ta.json

---    │   ├── i18n.js

    │   ├── service-worker.js

## 📊 Tech Stack    │   ├── serviceWorkerRegistration.js

    │   ├── App.js

### Backend:    │   └── index.js

- Django 4.2.7 + Django REST Framework    ├── package.json

- **Ultralytics YOLOv8** 8.0.227 ✅    └── .env

- PyTorch 2.1.1```

- Google Generative AI (Gemini)

- Cloudinary for image storage## 🔧 YOLO Model Integration

- Channels (WebSocket)

The YOLO detector is implemented in `backend/detection/utils.py`. You need to:

### Frontend:

- React 18.2.01. **Place your trained YOLO model** in `backend/ml_models/`

- React Router DOM (routing)

- React i18next (English/Tamil)2. **Update `utils.py`** to load your model:

- React Webcam (camera access)```python

- React Leaflet (mapping)# For PyTorch YOLO (ultralytics)

- Axios (API client)from ultralytics import YOLO

- Workbox (PWA/offline)self.model = YOLO(self.model_path)



---# For ONNX

import onnxruntime

## 🐛 Troubleshootingself.model = onnxruntime.InferenceSession(self.model_path)

```

### Backend won't start:

```powershell3. **Update detection logic** in the `detect` method to match your model's output format

# Check Python path

cd backend## 🌐 API Endpoints

..\venv\Scripts\python.exe manage.py check

### Authentication

# If port 8000 in use:- `POST /api/auth/users/` - Register new user

netstat -ano | findstr :8000- `POST /api/auth/jwt/create/` - Login (get JWT tokens)

Stop-Process -Id <PID> -Force- `POST /api/auth/jwt/refresh/` - Refresh access token

```- `GET /api/profile/` - Get user profile

- `PATCH /api/profile/` - Update user profile

### YOLO Model not loading:

```powershell### Detection

# Re-download model- `POST /api/detections/upload/` - Upload image for detection

cd backend- `POST /api/detections/get_disease_info/` - Get disease info from Gemini

..\venv\Scripts\python.exe download_model.py- `GET /api/detections/` - Get detection history

```- `GET /api/detections/{id}/` - Get specific detection

- `WS /ws/detect/realtime/` - WebSocket for real-time detection

### Frontend errors:

```powershell### Outbreak

cd frontend- `POST /api/outbreaks/` - Report an outbreak

npm install- `GET /api/outbreaks/recent/` - Get recent outbreaks (last 30 days)

npm start- `GET /api/outbreaks/` - Get all outbreaks

```

## 📱 PWA Installation

### Camera not working:

- Use localhost (not 127.0.0.1)### Desktop

- Grant camera permissions in browser1. Open the app in Chrome/Edge

- Check camera not used by another app2. Click the install icon in the address bar

3. Click "Install"

---

### Mobile

## 📱 PWA Installation1. Open the app in mobile browser

2. Click "Add to Home Screen" from browser menu

### Desktop (Chrome/Edge):3. The app will be installed as a native-like app

1. Open http://localhost:3000

2. Click install icon (⊕) in address bar## 🌍 Localization

3. App opens as standalone window

The app supports English and Tamil. To add more languages:

### Mobile:

1. Access http://[your-ip]:30001. Create a new translation file in `frontend/src/locales/`

2. Tap "Add to Home Screen"2. Add translations for all keys

3. Full-screen app experience3. Update `frontend/src/i18n.js` to include the new language

4. Add language option in Profile page

---

## 🔒 Security Considerations

## 🎓 Next Steps

### Production Deployment

1. **Test detection** with crop disease images1. **Change Django SECRET_KEY** in `.env`

2. **Add Gemini API key** for disease information2. **Set DEBUG=False** in production

3. **Configure Cloudinary** for image uploads3. **Configure ALLOWED_HOSTS** properly

4. **Test PWA installation** on mobile4. **Use PostgreSQL** instead of SQLite

5. **Deploy to production** (see TESTING_GUIDE.md)5. **Enable HTTPS** for both frontend and backend

6. **Secure API keys** (never commit .env files)

---7. **Configure CORS** properly for your domain



## 📞 Support## 🐛 Troubleshooting



For issues:### Backend Issues

- Check `TESTING_GUIDE.md` for detailed troubleshooting- **Import errors**: Make sure virtual environment is activated

- Review Django logs in backend terminal- **Database errors**: Check database credentials in `.env`

- Check browser console (F12) for frontend errors- **YOLO errors**: Verify model path and format

- Verify API responses in Network tab- **WebSocket errors**: Use `daphne` instead of `runserver`



---### Frontend Issues

- **API connection errors**: Check backend URL in `.env`

**Built with ❤️ for sustainable agriculture**- **Camera not working**: Ensure HTTPS or localhost

- **PWA not installing**: Check manifest.json and service worker

🌱 **Happy Disease Detection!** 🔍- **Map not loading**: Verify internet connection for map tiles


## 📄 License

This project is created for educational purposes.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📞 Support

For issues and questions, please create an issue in the repository.

## 🙏 Acknowledgments

- Django Rest Framework
- React.js
- YOLO (Ultralytics)
- Google Gemini API
- Cloudinary
- Leaflet Maps
