@echo off
cd /d "%~dp0.."
git add cv/labarthe_cv.tex
git commit -m "update CV"
git push
echo.
echo Send. The site will refresh in 1–2 minutes : https://simonlabarthe.github.io/mysite/media/labarthe_2026_cv.pdf
pause
