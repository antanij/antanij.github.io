@echo off
REM Builds static\media\CV_JAntani.tex -> static\media\CV_JAntani.pdf
REM Requires MiKTeX (or TeX Live) with xelatex on PATH. Double-click or run from any prompt.
setlocal
cd /d "%~dp0"
if not exist cv_build mkdir cv_build
REM Two passes so "Page X of Y" (lastpage) resolves correctly
xelatex -interaction=nonstopmode -output-directory=cv_build static\media\CV_JAntani.tex >nul
xelatex -interaction=nonstopmode -output-directory=cv_build static\media\CV_JAntani.tex
if exist cv_build\CV_JAntani.pdf (
  copy /Y cv_build\CV_JAntani.pdf static\media\CV_JAntani.pdf >nul
  echo.
  echo Done: static\media\CV_JAntani.pdf updated.
) else (
  echo.
  echo Build failed - see cv_build\CV_JAntani.log
)
pause
