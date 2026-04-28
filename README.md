# HR Management System

A comprehensive HR management system for housekeeping operations with job scheduling, performance analysis, worker database, and location mapping.

## Features

- 👥 **Worker Management** - Add, edit, delete workers with full details
- 📋 **Job Scheduling** - Create and manage housekeeping jobs with priorities
- 📅 **Schedule Management** - Worker shift scheduling and tracking
- 📊 **Performance Analysis** - Track worker performance with detailed metrics
- 🗺️ **Location Mapping** - View worker locations on Google Maps

## Tech Stack

- **Backend**: Python Flask
- **Database**: MySQL (via MySQL Workbench)
- **Frontend**: React.js
- **Maps**: Google Maps API

## Prerequisites

1. Python 3.8+
2. Node.js 16+
3. MySQL Server 8.0+
4. MySQL Workbench

## Setup Instructions

### 1. Database Setup (MySQL Workbench)

1. Open MySQL Workbench
2. Connect to your MySQL server
3. Open and run the `database_setup.sql` file:
   - File → Open SQL Script → Select `database_setup.sql`
   - Click "Execute" (or press Ctrl+Enter)

### 2. Backend Setup

```bash
cd backend

# Create virtual environment
python -m venv venv
venv\Scripts\activate  # On Windows

# Install dependencies
pip install -r requirements.txt

# Update database connection in app.py if needed
# Default: mysql+pymysql://root:password@localhost:3306/hr_management

# Run the backend server
python app.py
```

The backend will run on `http://localhost:5000`

### 3. Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Update Google Maps API key in src/components/LocationMap.js
# Replace 'YOUR_GOOGLE_MAPS_API_KEY' with your actual key

# Start the development server
npm start
```

The frontend will open at `http://localhost:3000`

## API Endpoints

### Workers
- `GET /api/workers` - Get all workers
- `POST /api/workers` - Create worker
- `PUT /api/workers/:id` - Update worker
- `DELETE /api/workers/:id` - Delete worker
- `GET /api/workers/stats` - Get worker statistics

### Jobs
- `GET /api/jobs` - Get all jobs (supports filters)
- `POST /api/jobs` - Create job
- `PUT /api/jobs/:id` - Update job
- `DELETE /api/jobs/:id` - Delete job
- `POST /api/jobs/:id/start` - Start job
- `POST /api/jobs/:id/complete` - Complete job

### Schedules
- `GET /api/schedules` - Get all schedules
- `POST /api/schedules` - Create schedule
- `PUT /api/schedules/:id` - Update schedule
- `DELETE /api/schedules/:id` - Delete schedule
- `GET /api/schedules/today` - Get today's schedules

### Performance
- `GET /api/performance` - Get performance records
- `POST /api/performance` - Create performance record
- `GET /api/performance/worker/:id/summary` - Get worker performance summary
- `GET /api/performance/leaderboard` - Get top performers
- `POST /api/performance/auto-calculate/:id` - Auto-calculate performance

### Locations
- `GET /api/locations` - Get all locations
- `POST /api/locations` - Create/update location
- `GET /api/locations/worker/:id` - Get worker location
- `GET /api/locations/map-view` - Get all locations for map

## Project Structure

```
hr-management-system/
├── backend/
│   ├── app.py              # Main Flask application
│   ├── requirements.txt    # Python dependencies
│   ├── models/
│   │   └── __init__.py     # Database models
│   └── routes/
│       ├── workers.py      # Worker API routes
│       ├── jobs.py         # Job API routes
│       ├── schedules.py    # Schedule API routes
│       ├── performance.py  # Performance API routes
│       └── locations.py    # Location API routes
├── frontend/
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── App.js          # Main React component
│   │   ├── App.css         # Styles
│   │   ├── index.js        # Entry point
│   │   └── components/
│   │       ├── Workers.js
│   │       ├── Jobs.js
│   │       ├── Schedules.js
│   │       ├── Performance.js
│   │       └── LocationMap.js
│   └── package.json
├── database_setup.sql      # MySQL database schema
└── README.md
```

## Configuration

### Database Connection

Edit `backend/app.py` to configure your MySQL connection:

```python
app.config['SQLALCHEMY_DATABASE_URI'] = 'mysql+pymysql://username:password@localhost:3306/hr_management'
```

### Google Maps API Key

1. Get an API key from [Google Cloud Console](https://console.cloud.google.com/)
2. Enable "Maps JavaScript API"
3. Update `frontend/src/components/LocationMap.js`:

```javascript
const GOOGLE_MAPS_API_KEY = 'YOUR_ACTUAL_API_KEY';
```

## Usage

1. Start MySQL and ensure the database is created
2. Run the backend: `cd backend && python app.py`
3. Run the frontend: `cd frontend && npm start`
4. Open browser at `http://localhost:3000`

## License

MIT License