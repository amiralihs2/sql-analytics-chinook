# SQL Analytics — Tiny Chinook
**Goal:** Practice SQL analytics on a tiny SQLite DB.  
**Data:** `data/chinook_tiny.sqlite` with `artists`, `albums`, `tracks`.  
**Stack:** SQLite, Python (pandas).

## 1) Problem
Answer common analytics questions (top artists, avg track length, revenue proxy).

## 2) Data
3 small tables; synthetic sample created for this repo.

## 3) Approach
Run `queries.sql` or use the notebook to execute and visualize results.

## 4) Results
See `notebooks/01-explore.ipynb` (renders a simple chart) and sample queries.

## 5) Reproducibility
```bash
python -m venv .venv && source .venv/bin/activate  # Windows: .\.venv\Scripts\activate
pip install -r requirements.txt
jupyter lab
```
Open the notebook and run all cells.

## 6) Next steps
- Add window functions and CTEs
- Create KPI views (e.g., average price per artist)
- Add more visualizations in `reports/`
