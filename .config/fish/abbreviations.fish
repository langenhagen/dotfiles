# This file contains custom fish abbreviations.
#
# Apparently, fish does not support transitive abbreviations, i.e. abbreviations used within
# abbreviations will not be expandend.
#
# Adding more abbreviations may increase the fish loading time on slow machines considerably.
# Therefore, some less used abbreviations are commented out. I plan to remove them after 1 year
# without need of use.
#
# author: andreasl

abbr -a fconf 'cd ~/.config/fish/ ; ls'
abbr -a sourcefish '. ~/.config/fish/config.fish'
abbr -a editabbr 'vim -p ~/.config/fish/abbreviations.fish; source ~/.config/fish/abbreviations.fish'
abbr -a fn 'functions'
abbr -a history 'history --show-time=\'%h-%d - %H:%M:%S \' | less'
abbr -a le 'less'

abbr -a tls 'tmux ls'
abbr -a tn 'tmux new-session -s'
abbr -a tk 'tmux kill-session -t'
abbr -a t1 'tmux kill-session -t 1'
abbr -a t2 'tmux kill-session -t 2'
abbr -a tp 'tmux kill-pane -t'
abbr -a tw 'tmux kill-window -t'

abbr -a c. 'cd ..'
abbr -a cd. 'cd ..'
abbr -a cd.. 'cd ..'
abbr -a cr  'cd (git rev-parse --show-toplevel)'  # cd to git project root

abbr -a !! 'eval \$history[1]'
abbr -a hi 'cat ~/.histout'

abbr -a cls 'clear; clear;'
abbr -a ht 'hashtag'
# abbr -a pc 'playground-cpp-compile.sh'  # commented out on 2026-10-06
abbr -a sn 'sanchar'

abbr -a pg 'ps aux | grep -i'

abbr -a b 'bash'
abbr -a p 'python'
abbr -a bp 'bpython'
abbr -a pv 'python --version'
abbr -a ppg 'mkdir foo && cd foo && python -m venv .venv && source .venv/bin/activate.fish && pip install -U pip bpython'
abbr -a ct "$bat_cmd --number --paging never"  # similar to cat, but via bat; $bat_cmd is set in environment-variables.fish
abbr -a f 'find -L . -iname'
abbr -a l 'lf'
abbr -a md 'mkdir -p'
abbr -a s. 'source .venv/bin/activate.fish'
abbr -a d. 'deactivate'
abbr -a shch 'shellcheck -x --exclude SC2059'
abbr -a th 'touch'
abbr -a vd 'vimdiff'
abbr -a wl 'wc -l'
abbr -a rp 'realpath'
# abbr -a psh 'poetry shell'  # deactivated 2025-11-05
abbr -a stop 'kill -STOP'
abbr -a cont 'kill -CONT'

abbr -a t 'tig'
abbr -a tb 'tig blame'
abbr -a ts 'tig show'

abbr -a tree 'tree -C -a'

abbr -a v 'vim -p'
abbr -a vg 'vim -p (cat ~/.histout)'
abbr -a vh 'vim -p (eval $history[1])'
abbr -a e 'vim -R "+normal :Explore\$" .'

# abbr -a xv 'xargs -o vim -p'  # xargs -o: Reopen stdin as /dev/tty in the child process before executing the command  # commented out on 2026-10-06
# abbr -a xx 'xargs -o vim -p'  # xargs -o: Reopen stdin as /dev/tty in the child process before executing the command  # commented out on 2026-10-06

# macOS bsdgrep ignores symlinks even with -R, so these use GNU grep there.
# The ggrep alias in aliases.fish gives it the same colour and excluded dirs.
switch (uname)
case 'Darwin'
    abbr -a h 'ggrep -HiRns'
    abbr -a g 'ggrep -i'
    abbr -a ch 'ggrep -HiRns --include=\*.{h,hpp,c,cpp,cc,m,mm,pch,java,swift,kt}'
    abbr -a cmh 'ggrep -HiRns --include={CMakeCache.txt,CMakeLists.txt,\*.cmake}'
    abbr -a bh 'ggrep -HiRns --include=\*.sh'
    abbr -a ph 'ggrep -HiRns --include=\*.py --exclude-dir={.venv\*,custom-eggs,site-packages}'
    abbr -a cfh 'ggrep -HiRns --include={\*.cfg,\*.conf,\*.conf.in,\*.ini,setup.py,requirements.txt,Makefile,\*.yaml}'

case '*'
    abbr -a h 'grep -HiRns'
    abbr -a g 'grep -i'
    abbr -a ch 'grep -HiRns --include=\*.{h,hpp,c,cpp,cc,m,mm,pch,java,swift,kt}'
    abbr -a cmh 'grep -HiRns --include={CMakeCache.txt,CMakeLists.txt,\*.cmake}'
    abbr -a bh 'grep -HiRns --include=\*.sh'
    abbr -a ph 'grep -HiRns --include=\*.py --exclude-dir={.venv\*,custom-eggs,site-packages}'
    abbr -a cfh 'grep -HiRns --include={\*.cfg,\*.conf,\*.conf.in,\*.ini,setup.py,requirements.txt,Makefile,\*.yaml}'
end

abbr -a mk 'make'
abbr -a cw "$bat_cmd --number --paging never (which"   # cw: cat (which - now using bat though
abbr -a shfmt 'shfmt --indent 4 --write'

abbr -a gb 'git branch'
abbr -a gbl 'git blame -n'
abbr -a gr 'git branch -r'
abbr -a gcl 'git clean -dxf'
abbr -a gcp 'git cherry-pick'
abbr -a gd 'git diff'
abbr -a gf 'git fetch --prune --tags'
# abbr -a gl 'fuzzy-git-log.sh'  # commented out on 2026-10-06
# abbr -a grl 'git reflog --date=iso'  # commented out on 2026-10-06
abbr -a gv 'git remote -v'
abbr -a gs 'git status --short --branch --untracked-files'
# abbr -a gsb 'git submodule update --init --recursive'  # commented out on 2026-10-06
# abbr -a gss 'git submodule status'  # commented out on 2026-10-06
abbr -a gsh 'git stash'
abbr -a gsp 'git stash pop'

abbr -a gco 'git checkout'
abbr -a gm 'git checkout master || git checkout main'

abbr -a gn 'git checkout -b'

abbr -a gbd 'git branch -D'

abbr -a gt 'git checkout -b tmp; or git checkout tmp; git branch'  # git branch tmp
abbr -a gct 'git checkout -b tmp; or git checkout tmp; git branch'  # git checkout tmp
abbr -a gdt 'if [ (git rev-parse --abbrev-ref HEAD) = "tmp" ]; git checkout master || git checkout master; end; git branch -D tmp; git branch'  # git delete tmp

abbr -a gp 'git pull --rebase'
# abbr -a gpl 'git pull --rebase'  # commented out on 2026-10-06
abbr -a gpm 'git pull --rebase origin master || git pull --rebase origin main'
# abbr -a gpc 'git pull --rebase origin master && git fetch --prune --tags && git submodule update --init --recursive --progress -v'  # commented out on 2026-10-06
# abbr -a bigpull 'git pull --rebase origin main && git fetch --prune --tags && git submodule update --init --recursive --progress -v'  # commented out on 2026-10-06

abbr -a gps 'git push'
# abbr -a gpf 'git push -f'  # commented out on 2026-10-06

abbr -a gra 'git rebase --abort'
abbr -a grc 'git rebase --continue'
abbr -a gri 'git rebase --interactive HEAD~10'

abbr -a gh 'git reset --hard HEAD'
abbr -a g1 'git reset --hard HEAD~1'
abbr -a g2 'git reset --hard HEAD~2'
abbr -a g3 'git reset --hard HEAD~3'
abbr -a g4 'git reset --hard HEAD~4'
abbr -a g5 'git reset --hard HEAD~5'
abbr -a g9 'git reset --hard HEAD~9'
abbr -a grs 'git reset --soft HEAD~1'

abbr -a ds 'git diff --color | diff-so-fancy'

abbr -a cm "git add -A; git commit -m (date +%T)-quicksave"

# abbr -a rpa 'reposet apply'  # commented out on 2026-10-06
# abbr -a rps 'reposet'  # commented out on 2026-10-06

abbr -a dc 'docker-compose'
abbr -a dcb 'docker-compose build'
abbr -a dcu 'docker-compose up'
abbr -a dcd 'docker-compose down'
abbr -a dcs 'docker-compose stop'
abbr -a dps 'docker ps'
abbr -a dka 'docker kill (docker ps --quiet)'

abbr -a oc 'opencode'
abbr -a ocr 'opencode --continue'
abbr -a cl 'claude'
abbr -a clr 'claude --resume'
abbr -a pc 'pclaude --permission-mode auto'
abbr -a pcr 'pclaude --permission-mode auto --resume'

# abbr -a k 'kokoro' # commented out on 2026-12-19

# abbr -a tl 'telepresence'  # commented out on 2026-10-06
# abbr -a tq 'telepresence quit'  # commented out on 2026-10-06

abbr -a d3 "download-m3u8 '"
abbr -a di3 'download-index-m3u8'

abbr -a ya "yt-dlp --audio-format mp3 --audio-quality 0 --continue --extract-audio --format bestaudio --ignore-errors --no-overwrites --output '%(title)s.%(ext)s' '"  # download a single youtube video as audio
abbr -a yl "yt-dlp -f 'bv*[vcodec^=avc1][height<=1080]+ba[acodec^=mp4a]/b[ext=mp4]' --merge-output-format mp4 --ignore-errors --no-overwrites --output '%(autonumber)s-%(title)s.%(ext)s' '"  # download a youtube playlist nicely
abbr -a yls "yt-dlp -f 'bv*[vcodec^=avc1][height<=786]+ba[acodec^=mp4a]/b[ext=mp4]' --merge-output-format mp4 --ignore-errors --no-overwrites --output '%(autonumber)s-%(title)s.%(ext)s' '"  # download a youtube playlist nicely in a smaller resolution
abbr -a yla "yt-dlp --audio-format mp3 --audio-quality 0 --continue --extract-audio --format bestaudio --ignore-errors --no-overwrites  --output '%(autonumber)s-%(title)s.%(ext)s' '"  # download an audio youtube playlist nicely
abbr -a y "yt-dlp -f 'bv*[vcodec^=avc1][height<=1080]+ba[acodec^=mp4a]/b[ext=mp4]' --merge-output-format mp4 '"  # download the video in a Chromecast-compatible format
abbr -a ys "yt-dlp -f 'bv*[vcodec^=avc1][height<=786]+ba[acodec^=mp4a]/b[ext=mp4]' --merge-output-format mp4 '"  # download the video in a Chromecast-compatible format in a smaller resolution

# OS dependent abbrs
switch (uname)
case 'Darwin'
    abbr -a sa "osascript -e 'tell application \"System Events\" to sleep'"
    abbr -a upsys 'cd ~/Admin/computer/setup-my-macos; time bash 900-update-system.sh; cd -;'
    # BSD xargs has no -r; it already skips the command when input is empty
    abbr -a pk 'ps aux | fzf --preview "" | tr -s "[:blank:]" | cut -d" " -f2 | xargs kill'

case 'Linux'
    abbr -a sa 'systemctl suspend -i'
    abbr -a upsys 'cd ~/Admin/computer/setup-my-ubuntu; time bash 10-my/900-update-system.sh; cd -;'
    abbr -a pk 'ps aux | fzf --preview "" | tr -s "[:blank:]" | cut -d" " -f2 | xargs -r kill'
end

switch (uname -n)
case "barn-ultra" "andreasl-yoga" "*KTHKH*"
    # Desktop machine related abbrs
    abbr -a prt 'cd "$PROTOFILES_DIR_PATH" ; find "$PROTOFILES_DIR_PATH" -name "*_proto.*"'

    abbr -a tks 'tricks'
    abbr -a alh 'add-to-one-line-help \''
    abbr -a olh 'one-line-help'

    abbr -a c 'code .'
    abbr -a s 'subl'
    abbr -a vc 'code'
    abbr -a sh 'subl (eval $history[1])'
    # abbr -a xs 'xargs subl'  # commented out on 2026-10-06

    switch (uname)
    # Desktop OS-dependent abbrs
    case  'Darwin'
        abbr -a now 'date \'+%s\' | pbcopy'  # the current timestamp since epoch in seconds

        # abbr -a xc 'open -a Xcode'  # commented out on 2026-10-06
        # abbr -a xcode 'open -a Xcode'  # commented out on 2026-10-06
        abbr -a o 'open'
        abbr -a o. 'open .'
        # abbr -a ox 'open .; exit'  # commented out on 2026-10-06
        # abbr -a xo 'xargs open'  # commented out on 2026-10-06
        # abbr -a oh 'for f in (eval $history[1]); open "$f"; end'  # commented out on 2026-10-06
        abbr -a ho 'eval $history[1] | pbcopy > ~/.histout'
        # abbr -a xh 'eval $history[1] | pbcopy > ~/.histout'  # commented out on 2026-10-06

        abbr -a goo "eval \$history[1] | sed 's|\(.+*\):[0-9]*:.*|\1|' | sed '/^Binary file.*matches\$/d' | sort -u | tee ~/.histout; pbcopy < ~/.histout"
        abbr -a xh "eval \$history[1] | sed 's|\(.+*\):[0-9]*:.*|\1|' | sed '/^Binary file.*matches\$/d' | sort -u | tee ~/.histout; pbcopy < ~/.histout"

        abbr -a pi 'pngpaste "$HOME/Desktop/"(date +%Y-%m-%d-%H-%M-%S)"-clipboard.png"'  # paste an image from clipboard to file

    case  'Linux'
        abbr -a now 'date \'+%s\' | xclip -fi -selection clipboard'  # the current timestamp since epoch in seconds

        abbr -a o 'xdg-open'
        abbr -a o. 'xdg-open .'
        # abbr -a ox 'xdg-open .; exit'  # commented out on 2026-10-06
        # abbr -a xo 'xargs xdg-open'  # commented out on 2026-10-06
        # abbr -a oh 'for f in (eval $history[1]); xdg-open "$f"; end'  # commented out on 2026-10-06
        abbr -a ho 'eval $history[1] | xclip -fi -selection clipboard > ~/.histout'
        # abbr -a xh 'eval $history[1] | xclip -fi -selection clipboard > ~/.histout'  # commented out on 2026-10-06

        abbr -a goo "eval \$history[1] | sed 's|\(.+*\):[0-9]*:.*|\1|' | sed '/^Binary file.*matches\$/d' | sort -u | xclip -fi -selection clipboard | tee ~/.histout"
        abbr -a xh "eval \$history[1] | sed 's|\(.+*\):[0-9]*:.*|\1|' | sed '/^Binary file.*matches\$/d' | sort -u | xclip -fi -selection clipboard | tee ~/.histout"

        abbr -a pi 'xclip -selection clipboard -t image/png -o > "$HOME/Desktop/"(date +%Y-%m-%d-%H-%M-%S)"-clipboard.png"'  # paste an image from clipboard to file

        abbr -a pbcopy 'xclip -selection clipboard'
        abbr -a pbc 'xclip -selection clipboard'
        abbr -a pbpaste 'xclip -selection clipboard -o'
    end
end
