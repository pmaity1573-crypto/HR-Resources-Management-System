import os
from flask import Flask, jsonify
from flask_cors import CORS
from apscheduler.schedulers.background import BackgroundScheduler
import pytz
from extensions import db

def create_app():
    app = Flask(__name__)
    
    # Configuration
    app.config['SECRET_KEY'] = os.environ.get('SECRET_KEY', 'hr-management-secret-key-2024')
    # Use SQLite for local testing (change to MySQL in production)
    app.config['SQLALCHEMY_DATABASE_URI'] = os.environ.get(
        'DATABASE_URL', 
        'sqlite:///hr_management.db'
    )
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
    
    # Disable trailing slash redirect
    app.url_map.strict_slashes = False
    
    # Initialize extensions
    db.init_app(app)
    CORS(app)
    
    # Root route - API status
    @app.route('/')
    def index():
        return jsonify({
            'message': 'HR Management API',
            'status': 'running',
            'endpoints': {
                'workers': '/api/workers',
                'jobs': '/api/jobs',
                'schedules': '/api/schedules',
                'performance': '/api/performance',
                'locations': '/api/locations'
            }
        })
    
    # Import models after db is initialized
    from models import Worker, Job, Schedule, Performance, WorkerLocation
    
    # Register blueprints
    from routes.workers import workers_bp
    from routes.jobs import jobs_bp
    from routes.schedules import schedules_bp
    from routes.performance import performance_bp
    from routes.locations import locations_bp
    
    app.register_blueprint(workers_bp, url_prefix='/api/workers')
    app.register_blueprint(jobs_bp, url_prefix='/api/jobs')
    app.register_blueprint(schedules_bp, url_prefix='/api/schedules')
    app.register_blueprint(performance_bp, url_prefix='/api/performance')
    app.register_blueprint(locations_bp, url_prefix='/api/locations')
    
    # Initialize scheduler
    scheduler = BackgroundScheduler(timezone=pytz.timezone('Asia/Kolkata'))
    scheduler.start()
    
    # Create tables
    with app.app_context():
        db.create_all()
    
    return app

if __name__ == '__main__':
    app = create_app()
    app.run(debug=True, host='0.0.0.0', port=5000)