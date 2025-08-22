
.PHONY: install run docker-build docker-run eval

install:
	python -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt

run:
	uvicorn app.main:app --host 0.0.0.0 --port 8000

docker-build:
	docker build -t reco-service:latest .

docker-run:
	docker run --rm -p 8000:8000 -e ARTIFACTS_DIR=/app/artifacts reco-service:latest

eval:
	python eval/evaluate.py --data_dir artifacts --k 10
