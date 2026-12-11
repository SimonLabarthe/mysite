@echo off
cd /d "%~dp0"
if not exist apercu mkdir apercu
pdflatex -interaction=nonstopmode -output-directory=apercu labarthe_cv.tex >nul
pdflatex -interaction=nonstopmode -output-directory=apercu labarthe_cv.tex >nul
if errorlevel 1 (echo Erreur LaTeX : voir apercu\labarthe_cv.log & pause & exit /b 1)
start "" apercu\labarthe_cv.pdf
