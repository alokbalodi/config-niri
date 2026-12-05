function ytdlp-sub --description "Download subtitles only (clean)"
    command yt-dlp \
        --skip-download \
        --write-subs \
        --write-auto-subs \
        --sub-lang en \
        --sub-format srt \
        -o "%(title)s.%(ext)s" \
        $argv

    return $status
end
