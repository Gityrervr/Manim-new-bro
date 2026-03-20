#!/bin/bash
set -e

echo "============================================"
echo "  Installing Manim Full Environment"
echo "============================================"

echo ""
echo "[1/4] Updating apt..."
sudo apt-get update -qq

echo ""
echo "[2/4] Installing system dependencies..."
sudo apt-get install -y \
  libcairo2-dev \
  libpango1.0-dev \
  ffmpeg \
  texlive \
  texlive-latex-extra \
  texlive-fonts-extra \
  texlive-science \
  pkg-config \
  python3-dev \
  dvipng \
  dvisvgm \
  > /dev/null 2>&1

echo ""
echo "[3/4] Installing Python packages..."
pip install --quiet \
  manim \
  jupyter \
  numpy \
  pillow \
  matplotlib

echo ""
echo "[4/4] Verifying..."
manim --version
python -c "from manim import *; print('✅ Manim import OK')"

echo ""
echo "============================================"
echo "  ✅ All done! Manim is ready."
echo "  Run: python -m manim -qh scene.py ClassName"
echo "============================================"
