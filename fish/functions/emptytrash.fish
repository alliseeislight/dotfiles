function emptytrash --wraps='rm -rf ~/.local/share/Trash/files/* ~/.local/share/Trash/info/*' --wraps='find ~/.local/share/Trash/files ~/.local/share/Trash/info -mindepth 1 -delete' --description 'alias emptytrash=find ~/.local/share/Trash/files ~/.local/share/Trash/info -mindepth 1 -delete'
    find ~/.local/share/Trash/files ~/.local/share/Trash/info -mindepth 1 -delete $argv
end
