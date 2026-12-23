@echo off
echo By using this script, you are abiding by the terms of the AGPL license attached to this toolkit.
set /p song_name=Enter the song filename (ex. TWC_AMHQ.mp3): 
set /p duration=Enter duration in seconds (optional, default is 65): 
echo Bitrate: will determine image quality for video, default is, "6000" works good for high image quality, "500" works but will result in worse image quality, "12000" should be the highest you set it to, higher means higher file size as well
echo A bitrate of 12000 results in 100MB per 65sec, so do the math accordingly.
set /p bitrate=Enter bitrate: 

if "%duration%"=="" set duration=65
if "%bitrate%"=="" set bitrate=6000

set "input_wav=%song_name%"
for %%F in ("%song_name%") do set "clean_name=%%~nF"
set "output_ts=OUT_LOT8_%clean_name%.ts"
#set "input_video=output_file.ts"
set "input_image=LOT8_HD.png"
set "logo_wav=LOT8_SonicLogo.wav"
set "combined_wav=combined_audio.wav"

ffmpeg -y -i "%logo_wav%" -i "%input_wav%" -filter_complex "[0:0][1:0]concat=n=2:v=0:a=1[outa]" -map "[outa]" "%combined_wav%"

ffmpeg -y -loop 1 -framerate 30000/1001 -i "%input_image%" -i "%combined_wav%" -vf "scale=1920:1080:flags=lanczos,format=yuv420p" -c:v mpeg2video -b:v %bitrate%k -minrate %bitrate%k -maxrate %bitrate%k -bufsize 1835k -g 15 -bf 2 -dc 10 -c:a ac3 -ar 48000 -b:a 448k -t %duration% -f mpegts "%output_ts%"
del "%combined_wav%" >nul 2>&1

echo Process completed!
pause
