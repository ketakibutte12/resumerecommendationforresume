
# Recommendation System — Production Wrapper

This folder adds a **production-style wrapper** to turn a research/notebook repo into a deployable service:
- **FastAPI** service: `/recommend`, `/similar_items`, `/health`
- **Offline evaluation**: Precision@K, Recall@K, NDCG@K
- **Dockerfile**, **Makefile**, and run scripts
- A **default TF-IDF adapter** you can swap with your model

## Folder layout
```
app/
  adapter.py          # implement `RecommenderAdapter` for your model
  main.py             # FastAPI app
eval/
  evaluate.py         # offline metrics
artifacts/            # put items.csv (+ your model artifacts) here
Dockerfile
Makefile
requirements.txt
scripts/serve.sh
scripts/evaluate.sh
README_PORTFOLIO.md
```

## Quickstart
```bash
# 1) Add your data/artifacts
#   - artifacts/items.csv (columns: item_id,title,tags?,description?,price?)
#   - if you have your own model, adjust app/adapter.py to load and score.

# 2) Run locally
pip install -r requirements.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000

# 3) Test
curl 'http://localhost:8000/health'
curl 'http://localhost:8000/similar_items?item_id=10&n=5'
curl 'http://localhost:8000/recommend?user_id=5&n=10'

# 4) Evaluate offline (requires artifacts/interactions.csv)
python eval/evaluate.py --data_dir artifacts --k 10

# 5) Docker
make docker-build
make docker-run
```
## Resume bullet (copy-paste)
- **Productized a recommendation system** by adding a **FastAPI** API, **Docker** packaging, and **offline evaluation** (Precision@K/Recall@K/NDCG@K); upgraded a research repo into a deployable service.
