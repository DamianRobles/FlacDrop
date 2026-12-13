#!/bin/bash
set -e
# Trabaja siempre en la carpeta del script, se ejecute desde donde se ejecute.
cd "$(dirname "$0")"

echo "============================================"
echo "  FLAC / OPUS to MP3 Converter - Configuracion"
echo "============================================"
echo ""

if ! command -v python3 &>/dev/null; then
    echo "ERROR: Python3 no encontrado. Instala Python 3.8+"
    exit 1
fi

if ! python3 -c "import tkinter" &>/dev/null; then
    echo "ERROR: Falta Tkinter, necesario para la ventana del programa."
    echo "En Debian/Ubuntu/Mint: sudo apt install python3-tk"
    exit 1
fi

# Un intento fallido puede dejar .venv a medias, por eso no basta con que exista la carpeta.
if [ ! -f ".venv/bin/activate" ] || ! .venv/bin/python -c "" &>/dev/null; then
    echo "Creando entorno virtual..."
    if ! python3 -m venv --clear .venv; then
        echo ""
        echo "ERROR: No se pudo crear el entorno virtual."
        echo "En Debian/Ubuntu/Mint: sudo apt install python3-venv"
        echo "Si dice permiso denegado (se ejecuto antes con sudo): sudo rm -rf .venv"
        exit 1
    fi
fi

echo "Instalando dependencias..."
source .venv/bin/activate
pip install -r requirements.txt --quiet

echo "Descargando FFmpeg..."
python download_ffmpeg.py --platform linux

chmod +x bin/linux/ffmpeg bin/linux/ffprobe 2>/dev/null || true

echo ""
echo "Configuracion completada."
echo "Ejecuta ./run.sh para iniciar el programa."
