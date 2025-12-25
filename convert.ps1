# Navigate to the directory containing your audio files
# CHANGE TO DIRECTORY WITH AUDIO DATA
cd "data"

# Loop through all mp3 files and convert them
Get-ChildItem *.mp3 | ForEach-Object {
    $base = $_.BaseName
    ffmpeg -i $_.Name -ac 1 -ar 16000 "$base.wav"
}