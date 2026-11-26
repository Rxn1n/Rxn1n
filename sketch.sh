#!/usr/bin/env bash
# Print the workbench as 78 columns of Unicode Braille in a UTF-8 terminal.
# Honor redirected output and terminals that have color disabled.
set -eu
color=''
reset=''
if [[ -t 1 && -z ${NO_COLOR:-} && ${TERM:-dumb} != dumb ]]; then
    color=$'\033[38;5;215m'
    reset=$'\033[0m'
fi
while IFS= read -r row; do
    printf '%s%s%s\n' "$color" "$row" "$reset"
    if [[ -t 1 ]]; then sleep 0.08; fi
done <<'WORKBENCH'
               ⠄ ⠄⠄⢄                                            ⠄⠄⠁⠄ ⠁⠅
             ⠄⠁⠁⠁⠄⠁⠄⠑⢄                                         ⠐⠶⢶⣤⣄ ⠄⠐⢄
            ⠁  ⠄⠁ ⠁⠄⠁⠄⢷                                       ⠁⡀⠁⡀⠍⠍⠙⠁  ⠑⢅⠄
          ⠔⠁⠁⠁⠁⠁ ⠄⠁⠄⠁⠄⢄⠵         ⢀⢀⢀⢀⣀⢀⣀⢀⢀⣀                ⢀  ⢸⠁⣜⠁⠔ ⠁     ⠑⠅
         ⢀⠁⠄⠄⠄⠄⢅⠁⠁⠁⠅ ⢠⠏⠄      ⠜⠉⠉⠉⠉⠉⠉⠉⠉⠁⠁⢵⠍⢵               ⣝ ⠠⠇⣴⢁⠜⢁⠖      ⠔⠄
        ⠁⠁ ⠄ ⠅⠅⠄⠅⢄⣀⠁⠐⠁⠐⠁      ⠅ ⢅⢤⠤⠤⠄⠄⠄  ⢽⠁⠄⠍⠅             ⢭⢤⢿⢷⣶⠍⠔⠉      ⢰⢁⠁
     ⢀⠄ ⠁⠁⠁⠁ ⠄⠁⠁⠅⠄⠐⠶⢤⡔⠁       ⠅ ⠐⠔⠐⠔  ⠁  ⢽⠁⠄⠁⠅             ⢙⣁⠙⢟⠍⠁        ⠌⠔
     ⠁ ⠁ ⠄ ⠁⠁  ⠅⠁⠅⠕⠁ ⠙⢄      ⢐⠅ ⠑⠐⠓⠐⠐⠐⠁  ⣗⠁⠄⠁⠅   ⢀⢀       ⣠⣽⠍⠁          ⢰⢁⠁
    ⠁        ⠁⠁⠅ ⠄ ⠅⠁⢅⠙⠄     ⢐⠷⢤⢤⢤⢤⢤⢤⢤⢤⢤⢴⣇ ⠅ ⠅ ⠅⠅⠅⠍⠁⠁ ⢀ ⢀⣼⣿⠏⠔⢀          ⠟⠄
  ⠔⠐⠐⠐⠐⠐⠐⠐⠐⠴⢴⢄ ⠅  ⠅⠄⠁⠄⠙⠶⢀⣤⡶⠴⢄ ⢁⣥⣥⣅⢁⢅⠁⢁⠉⢅⠍⢅⠅⠅⠄  ⠄⠍⢁⢑ ⠁⢀⠍⢡⢡⢄⠍⠁⢁⡍⠁⠄     ⢀⢀⣄⢇⢀
 ⠅         ⠁ ⠅⠅    ⠅⠁   ⠼⢙⠗⢒⠡⢕⠛⢿⠟⠛⢑⢝⠝⢝⢝⠝⠁⠵⠅⠅⠑⢀⠄⠔⠉⢁⠁⠅⢁⣼⠁⠁⠁ ⠁ ⢼⠅   ⠄⢅⠄⠅ ⠁⠅⠁⢀   ⠄
 ⠅          ⠅ ⠁⠄    ⠁⠅⠁⠅⠁ ⠍⠅⠑⠄⠑ ⢁⢀⢙⢙⢙⢑⢁⣀⢅⢤⢅⣥⢅⣥⢥⣤⣥⣥⣥⣥⣉⣁⣉⣉⢉⣉⢉⣉⢁⣀⢅⢄⠔ ⠑⠐⠛⠙⠑⠑⠐⢁⠁⠅⠕⠅
            ⠁ ⠅⠅  ⠁    ⠅⠐⠁⠁⠄ ⠅  ⠉⠁⠉⠁⠉⠉⠉⠁⠉⠁⠉⠁⠉⠁⠉⠁⠉⠉⠉⠉⠉⠉⠉⠉⠉⠁⠉⠁⠉⠁⠉⠁⠉⠉⠉⠁⠉⠁⠁⠁⠁⠁⠁⠁⠁⠁
WORKBENCH
