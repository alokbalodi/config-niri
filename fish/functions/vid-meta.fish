function vid-meta --description "Strip metadata from common video formats while preserving streams and filenames"
    for f in *.{mkv,mp4,mov,m4v,avi,webm,ts,m2ts}
        test -f "$f"; or continue

        set ext (path extension "$f")
        set base (path change-extension "" "$f")
        set tmp "$base.tmp$ext"

        ffmpeg -hide_banner -loglevel error -y \
            -i "$f" \
            -map 0 \
            -map_metadata -1 \
            -c copy \
            "$tmp"

        if test $status -eq 0
            mv "$tmp" "$f"
            echo "✓ $f"
        else
            rm -f "$tmp"
            echo "✗ Failed: $f"
        end
    end
end
