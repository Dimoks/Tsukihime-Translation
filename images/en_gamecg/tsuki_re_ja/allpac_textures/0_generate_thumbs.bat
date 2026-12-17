@echo off
chcp 65001 >nul
if not exist thumb md thumb
for %%I in (*.png) do (
	echo Processing: %%~nxI
	magick "%%I" -resize 16.69%% ^
			-define png:exclude-chunk=date,time,tEXt,zTXt ^
			"thumb\%%~nxI"
)
pause
