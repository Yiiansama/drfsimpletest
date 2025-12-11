# Script de construcción para Windows PowerShell
$ErrorActionPreference = "Stop"

pip install -r requirements.txt

python manage.py collectstatic --no-input
python manage.py migrate


