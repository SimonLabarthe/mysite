@echo off
cd /d "%~dp0"
if not exist apercu mkdir apercu
pdflatex -interaction=nonstopmode -output-directory=apercu labarthe_2026_cv.tex >nul
pdflatex -interaction=nonstopmode -output-directory=apercu labarthe_2026_cv.tex >nul
if errorlevel 1 (echo LaTeX error: see cv\apercu\labarthe_2026_cv.log & pause & exit /b 1)
REM HERE: copy the fresh PDF to cv\labarthe_2026_cv.pdf, the path index.html now links to (it used to go to media\)
copy /y apercu\labarthe_2026_cv.pdf labarthe_2026_cv.pdf >nul
cd ..
git add cv/labarthe_2026_cv.tex
REM HERE: -f forces git to take the PDF even though cv\.gitignore says *.pdf; without it the PDF never reaches GitHub (that was the 404)
git add -f cv/labarthe_2026_cv.pdf
git commit -m "update CV"
git push
echo.
REM HERE: printed link now matches where the CV really is
echo Sent. The site will refresh in 1-2 minutes : https://simonlabarthe.github.io/mysite/cv/labarthe_2026_cv.pdf
pause
