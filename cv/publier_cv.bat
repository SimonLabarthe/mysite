@echo off
cd /d "%~dp0.."
git add cv/labarthe_cv.tex
git commit -m "update CV"
git push
echo.
echo Envoye. Le site se met a jour en 1-2 min : https://simonlabarthe.github.io/mysite/media/labarthe_2026_cv.pdf
pause
