#!/bin/bash
cd "$(dirname "$0")"

if [ ! -f ".venv/bin/activate" ]; then
    echo "ERROR: Falta la configuracion inicial. Ejecuta primero ./setup.sh"
    exit 1
fi

source .venv/bin/activate
python main.py
