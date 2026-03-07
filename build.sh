#!/usr/bin/env bash
# Exit on error
set -o errexit

# Install your project requirements
pip install -r requirements.txt

# Convert static asset files (CSS/Images)
python manage.py collectstatic --no-input

# Apply database migrations
python manage.py migrate