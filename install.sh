#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

name=breeze-chameleon-extras
icons=${XDG_DATA_HOME:-$HOME/.local/share}/icons

build() {
    local variant=$1 theme=$2/$name-$1
    mkdir -p "$theme"
    cp -a --remove-destination "upstream/$variant/." "$theme/"
    cp --remove-destination icons/*/*.svg "$theme/apps/48/"
    sed -i -E "s/^(Name[^=]*)=.*/\1=Breeze Chameleon Extras ${variant^}/
        s/^(Comment[^=]*)=.*/\1=Breeze icons for KDE Plasma, expanded for third-party apps/
        s/^Inherits=.*/Inherits=breeze,hicolor/" "$theme/index.theme"
}

if [[ ${1:-} == --build ]]; then
    build dark "${2:?}"
    build light "$2"
    exit
fi

if [[ ! -t 0 || ! -t 1 ]]; then
    echo "Run ./install.sh in a terminal. / Ejecuta ./install.sh en una terminal." >&2
    exit 1
fi

blue=$'\e[38;2;61;174;233m' green=$'\e[38;2;39;174;96m' red=$'\e[38;2;237;21;21m'
bold=$'\e[1m' dim=$'\e[2m' off=$'\e[0m'

english() {
    slogan="Breeze icons for KDE Plasma, expanded for 3rd-party apps"
    keys="↑ ↓ move   Enter choose   q quit"
    ask_version="Which version do you want?"
    dark="Dark    for dark color schemes"
    light="Light   for light color schemes"
    both="Both"
    language="Cambiar a español"
    quit="Quit"
    ask_apply="Use it now?"
    yes="Yes"
    no="No, only install it"
    copying="Copying the icons"
    copied="Installed in"
    applied="Icons applied. If an app still shows the old ones, open it again."
    manual="Choose it in System Settings → Icons."
    failed="Could not install the icons:"
}

spanish() {
    slogan="Íconos Breeze para KDE Plasma, ampliados para apps de terceros"
    keys="↑ ↓ mover   Enter elegir   q salir"
    ask_version="¿Qué versión quieres?"
    dark="Dark    para esquemas de color oscuros"
    light="Light   para esquemas de color claros"
    both="Las dos"
    language="Switch to English"
    quit="Salir"
    ask_apply="¿Quieres usarlos ahora?"
    yes="Sí"
    no="No, solo instalarlos"
    copying="Copiando los íconos"
    copied="Instalados en"
    applied="Íconos aplicados. Si alguna app muestra los anteriores, vuelve a abrirla."
    manual="Elígelos en Preferencias del sistema → Iconos."
    failed="No se pudieron instalar los íconos:"
}

header() {
    printf '\e[H\e[2J\n  %s\n  %s\n\n' "$blue$bold◆ Breeze Chameleon Extras$off" "$dim$slogan$off"
}

menu() {
    local title=$1 key rest i
    shift
    choice=0
    header
    printf '  %s\n\n\e[s' "$bold$title$off"
    while true; do
        printf '\e[u'
        for ((i = 0; i < $#; i++)); do
            if ((i == choice)); then
                printf '\e[K  %s\n' "$blue$bold❯ ${*:i+1:1}$off"
            else
                printf '\e[K    %s\n' "${*:i+1:1}"
            fi
        done
        printf '\n  %s' "$dim$keys$off"
        IFS= read -rsn1 key || exit 1
        if [[ $key == $'\e' ]]; then
            rest=
            read -rsn2 -t 0.05 rest || true
            key+=$rest
        fi
        case $key in
            $'\e[A' | $'\eOA' | k) choice=$(((choice + $# - 1) % $#)) ;;
            $'\e[B' | $'\eOB' | j) choice=$(((choice + 1) % $#)) ;;
            [1-9]) if ((key <= $#)); then choice=$((key - 1)); fi ;;
            '') return ;;
            q | $'\e') exit 0 ;;
        esac
    done
}

copy() {
    local variant=$1 frames=(⠋ ⠙ ⠹ ⠸ ⠼ ⠴ ⠦ ⠧ ⠇ ⠏) i=0 job error
    error=$(mktemp)
    build "$variant" "$icons" 2> "$error" &
    job=$!
    while kill -0 "$job" 2> /dev/null; do
        printf '\r  %s %s' "$blue${frames[i++ % 10]}$off" "$copying (${variant^})"
        sleep 0.08
    done
    if ! wait "$job"; then
        printf '\r\e[K  %s\n\n%s\n' "$red✗ $failed$off" "$(< "$error")"
        exit 1
    fi
    printf '\r\e[K  %s %s\n' "$green✓$off" "$copied ${icons/#$HOME/\~}/$name-$variant"
}

apply() {
    local tool
    for tool in /usr/libexec/plasma-changeicons /usr/lib/plasma-changeicons /usr/lib/*/libexec/plasma-changeicons; do
        if [[ -x $tool ]] && "$tool" "$name-$1" &> /dev/null; then
            dbus-send --session --type=signal /KIconLoader org.kde.KIconLoader.iconChanged int32:0 2> /dev/null || true
            printf '  %s %s\n' "$green✓$off" "$applied"
            return
        fi
    done
    printf '  %s %s\n' "$blue→$off" "$manual"
}

trap 'printf "\e[?25h\n"' EXIT
trap 'exit 130' INT
printf '\e[?25l'

case ${LC_ALL:-${LC_MESSAGES:-${LANG:-}}} in
    es*) spanish ;;
    *) english ;;
esac

while true; do
    menu "$ask_version" "$dark" "$light" "$both" "$language" "$quit"
    case $choice in
        0) variants=(dark) ;;
        1) variants=(light) ;;
        2) variants=(dark light) ;;
        3) if [[ $quit == Quit ]]; then spanish; else english; fi; continue ;;
        4) exit 0 ;;
    esac
    break
done

if ((${#variants[@]} == 2)); then
    menu "$ask_apply" "Dark" "Light" "$no"
    answers=(dark light "")
else
    menu "$ask_apply" "$yes" "$no"
    answers=("${variants[0]}" "")
fi
use=${answers[choice]}

header
mkdir -p "$icons"
for variant in "${variants[@]}"; do copy "$variant"; done
if [[ $use ]]; then
    apply "$use"
else
    printf '  %s %s\n' "$blue→$off" "$manual"
fi
