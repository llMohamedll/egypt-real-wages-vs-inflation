# Egypt real wages — reproducible pipeline.
#   make data      rebuild the CPI index from the raw CBE YoY workbook
#   make analysis  execute the notebook (writes CSV, charts, dashboard, PNG)
#   make sql       run the SQL queries against the processed CSV
#   make all       data + analysis + sql

PY ?= python3

.PHONY: all data analysis sql clean

all: data analysis sql

data:
	$(PY) scripts/build_cpi_index.py

analysis:
	$(PY) -m jupyter nbconvert --to notebook --execute --inplace \
		--ExecutePreprocessor.timeout=900 notebooks/01_analysis.ipynb

sql:
	$(PY) sql/run_all.py

clean:
	rm -f outputs/egypt_wages_dashboard*.html outputs/egypt_wages_dashboard.png \
		outputs/charts/*.html data/processed/*.csv
