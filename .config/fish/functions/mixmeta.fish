function mixmeta
    for f in $argv
        set -l f (path resolve $f)
        set -l q (path basename (path change-extension "" $f) | string replace -r "^playlist" "" | string replace -a _ " ")
        set -l line (yt-dlp --skip-download --no-warnings --playlist-items 1 --print "%(id)s|||%(title)s|||%(channel)s|||%(upload_date)s" "ytsearch1:$q")
        set -l p (string split "|||" -- $line)
        echo "$q  ->  $p[2]  ($p[3])"
        curl -sfL -o /tmp/mixart.jpg https://i.ytimg.com/vi/$p[1]/maxresdefault.jpg; or curl -sfL -o /tmp/mixart.jpg https://i.ytimg.com/vi/$p[1]/hqdefault.jpg
        beet import -A -q "$f"
        beet modify -y "path:$f" title="$p[2]" artist="$p[3]" album="Mixes" year=(string sub -l 4 $p[4]) comments="https://youtu.be/$p[1]"
        beet embedart -y -f /tmp/mixart.jpg "path:$f"
    end
end
