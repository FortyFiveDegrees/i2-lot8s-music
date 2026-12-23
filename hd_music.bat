@echo off
echo By using this script, you are abiding by the terms of the AGPL license attached to this toolkit.
set /p song_name=Enter the song filename (ex. TWC_AMHQ.mp3): 
set /p duration=Enter duration in seconds (optional, default is 65): 

if "%duration%"=="" set duration=65

set "input_wav=%song_name%"
for %%F in ("%song_name%") do set "clean_name=%%~nF"
set "output_ts=OUT_LOT8_%clean_name%.ts"
#set "input_video=output_file.ts"
set "input_image=LOT8_HD.png"
set "logo_wav=LOT8_SonicLogo.wav"
set "combined_wav=combined_audio.wav"

ffmpeg -y -i "%logo_wav%" -i "%input_wav%" -filter_complex "[0:0][1:0]concat=n=2:v=0:a=1[outa]" -map "[outa]" "%combined_wav%"

ffmpeg -y -loop -1 -framerate 30000/1001 -i "%input_image%" -i "%combined_wav%" -vf "scale=1920:1080,format=yuv420p" -c:v mpeg2video -c:a ac3 -ar 48000 -b:a 448k -t %duration% -f mpegts "%output_ts%"
#ffmpeg -loop 1 -framerate 30000/1001 -i P1092464.jpg -i combined_audio.wav -vf "scale=1920:1080,format=yuv420p" -c:v h264_nvenc -cq 20 -c:a ac3 -b:a 448k -ar 48000 -t 65 test.ts
del "%combined_wav%" >nul 2>&1

echo Process completed!
pause
