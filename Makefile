.PHONY: up down logs help up-local down-local

# Docker Compose helpers
up:
	@echo "Starting containers..."
	docker compose up -d
	@echo "Backend running at http://localhost:7860"
	@echo "Frontend running at http://localhost:3000"

down:
	@echo "Stopping containers..."
	docker compose down

build:
	@echo "Building all containers..."
	docker compose build

logs:
	@echo "Fetching logs..."
	docker compose logs -f

help:
	@echo "Available commands:"
	@echo "  make up       - Start containers in detached mode"
	@echo "  make down     - Stop and remove containers"
	@echo "  make logs     - Show container logs"
	@echo "  make build    - Build all containers"
	@echo "  make help     - Show this help message"
	@echo ""
	@echo "Local development targets:"
	@echo "  make up-local - Start local dev servers (frontend + backend)"
	@echo "  make down-local - Stop local dev servers"

# Local development targets
up-local:
	@echo "Starting local development servers..."
	@echo "Backend: uvicorn app.main:app --reload --port 8000"
	@echo "Frontend: npm run dev"
	@echo ""
	@echo "Open http://localhost:3000 for frontend"
	@echo "Open http://localhost:8000 for backend API"

down-local:
	@echo "Stopping local development servers..."
	@echo "Kill any running uvicorn and npm processes"

model-setup:
	@echo "Setting up ML models..."
	@echo "Installing backend dependencies..."
	pip install -r requirements.txt 2>/dev/null || pip install rembg mediapipe
	@echo "Downloading BiRefNet portrait model..."
	python -c "from rembg import new_session; new_session('birefnet-portrait')"
	@echo "Downloading MediaPipe face detector model..."
	mkdir -p /tmp/models && python -c "import urllib.request; urllib.request.urlretrieve('https://storage.googleapis.com/mediapipe-models/face_detector/blaze_face_short_range/float16/latest/blaze_face_short_range.tflite', '/tmp/models/blaze_face_short_range.tflite')"
	@echo "Models downloaded successfully!"
	@echo "Models saved to /tmp/models/"
	@echo "To use in Docker, rebuild: make down && make up"
