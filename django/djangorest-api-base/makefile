VENV = venv
PYTHON = $(VENV)/bin/python3
PIP = $(VENV)/bin/pip

up:
	docker-compose up -d

down:
	docker-compose down

build:
	docker-compose build

lint: 
	xenon flake8 black 

xenon:
	xenon src \
	--max-absolute A \
	--max-modules A \
	--max-average A \
	--exclude "src/venv/*"

flake8:
	flake8 ./src \
	--ignore=E203,W503 \
	--count \
	--show-source \
	--exclude=src/venv
black:
	black --check --diff ./src/

reformat:
	isort ./src/
	black ./src/ 

rpyc:
	find . | grep -E "/(__pycache__|\.pyc|\.pyo/)" | xargs rm -rf