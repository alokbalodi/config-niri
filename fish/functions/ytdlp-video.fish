function ytdlp-video --description "yt-dlp with sane defaults"
    command yt-dlp \
        -f "bv*+ba/b" \
        --merge-output-format mp4 \
        -o "%(title)s.%(ext)s" \
        $argv

    return $status
end
