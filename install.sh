#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

name=breezier
icons=${XDG_DATA_HOME:-$HOME/.local/share}/icons

light_ink() {
    { find upstream/breeze -type f \( ! -path '*/apps/*' -o -name '*-symbolic.svg' \) -printf '%P\0' && find icons/symbolic -type f -printf 'categories/symbolic/%P\0' && find icons/sized -type f -printf '%P\0'; } |
        (cd "$1" && xargs -0 sed -i -Ez 's/(ColorScheme-Text\s*\{\s*color:\s*)#\w+/\1#fcfcfc/g
            s/(ColorScheme-Background\s*\{\s*color:\s*)#\w+/\1#2a2e32/g
            s/#232629/#fcfcfc/g')
}

build() {
    local variant=$1 theme=$2/$name-$1 inherits=breeze
    if [[ $variant == dark ]]; then inherits=breeze-dark,breeze; fi
    rm -rf "$theme" && mkdir -p "$theme/categories/symbolic" &&
        cp -av --remove-destination "upstream/$variant/." "$theme/" &&
        cp -av --remove-destination upstream/breeze/. "$theme/" &&
        if [[ $variant == dark ]]; then cp -av --remove-destination upstream/breeze-dark/. "$theme/"; fi &&
        cp -v --remove-destination icons/{new,restored}/*.svg "$theme/apps/48/" &&
        cp -av --remove-destination upstream/straight/. "$theme/" &&
        if [[ $variant == light ]]; then cp -av --remove-destination upstream/straight-light/. "$theme/"; fi &&
        cp -av --remove-destination icons/sized/. "$theme/" &&
        # Their own drawings in other sizes would win over ours. Tray glyphs use the text color.
        for icon in "$theme"/apps/{16,22,24,32,64}/*.svg; do
            if [[ -e icons/new/${icon##*/} || -e icons/restored/${icon##*/} ]] && ! grep -q ColorScheme-Text "$icon"; then ln -sf "../48/${icon##*/}" "$icon"; fi
        done &&
        cp -v --remove-destination icons/symbolic/*.svg "$theme/categories/symbolic/" &&
        ln -sfn symbolic "$theme/categories/symbolic@2x" &&
        ln -sfn symbolic "$theme/categories/symbolic@3x" &&
        sed -i -E "s/^(Name[^=]*)=.*/\1=Breezier ${variant^}/
            s/^(Comment[^=]*)=.*/\1=Breeze icons for KDE Plasma, expanded for third-party apps/
            s/^Inherits=.*/Inherits=$inherits,hicolor/
            s|^Directories=|&categories/symbolic,categories/symbolic@2x,categories/symbolic@3x,|" "$theme/index.theme" &&
        printf '\n[categories/symbolic%s]\nSize=22\nScale=%s\nContext=Categories\nType=Scalable\nMinSize=16\nMaxSize=256\n' \
            "" 1 @2x 2 @3x 3 >> "$theme/index.theme" &&
        if [[ $variant == dark ]]; then light_ink "$theme"; fi
}

if [[ ${1:-} == --build ]]; then
    build dark "${2:?}" > /dev/null
    build light "$2" > /dev/null
    exit
fi

if [[ ! -t 0 || ! -t 1 ]]; then
    echo "Run ./install.sh in a terminal." >&2
    exit 1
fi

export LC_ALL=C.UTF-8

codes=(ᴇɴ ᴇꜱ ᴘᴛ ꜰʀ ᴅᴇ ɪᴛ ᴘʟ ᴛʀ ʀᴜ ᴢʜ ᴊᴀ)
languages=(English Español "Português (Brasil)" Français Deutsch Italiano Polski Türkçe Русский 简体中文 日本語)

translate() {
    case $1 in
        0) text=("Which version do you want?" "for dark color schemes" "for light color schemes" "Both" "Change language" "Use the icons now?" "Yes" "No, only install them" "Installed" "Icons applied. If an app still shows the old ones, open it again." "Choose them in System Settings → Icons." "Could not install the icons:" "move" "choose" "quit" "Add file types your system may not know yet?" "No") ;;
        1) text=("¿Qué versión quieres?" "para esquemas de color oscuros" "para esquemas de color claros" "Las dos" "Cambiar idioma" "¿Usar los íconos ahora?" "Sí" "No, solo instalarlos" "Instalado" "Íconos aplicados. Si alguna app muestra los anteriores, vuelve a abrirla." "Elígelos en Preferencias del sistema → Iconos." "No se pudieron instalar los íconos:" "mover" "elegir" "salir" "¿Agregar tipos de archivo que tu sistema quizás no conoce?" "No") ;;
        2) text=("Qual versão você quer?" "para esquemas de cores escuros" "para esquemas de cores claros" "As duas" "Mudar idioma" "Usar os ícones agora?" "Sim" "Não, só instalar" "Instalado" "Ícones aplicados. Se algum app ainda mostrar os antigos, abra-o de novo." "Escolha-os em Configurações do sistema → Ícones." "Não foi possível instalar os ícones:" "mover" "escolher" "sair" "Adicionar tipos de arquivo que o sistema talvez não conheça?" "Não") ;;
        3) text=("Quelle version voulez-vous ?" "pour les couleurs sombres" "pour les couleurs claires" "Les deux" "Changer de langue" "Utiliser les icônes maintenant ?" "Oui" "Non, seulement les installer" "Installé" "Icônes appliquées. Si une application affiche encore les anciennes, rouvrez-la." "Choisissez-les dans Configuration du système → Icônes." "Impossible d'installer les icônes :" "déplacer" "choisir" "quitter" "Ajouter des types de fichiers que le système ne connaît peut-être pas ?" "Non") ;;
        4) text=("Welche Version möchtest du?" "für dunkle Farbschemata" "für helle Farbschemata" "Beide" "Sprache ändern" "Symbole jetzt verwenden?" "Ja" "Nein, nur installieren" "Installiert" "Symbole angewendet. Zeigt eine App noch die alten, öffne sie neu." "Wähle sie unter Systemeinstellungen → Symbole." "Die Symbole konnten nicht installiert werden:" "bewegen" "wählen" "beenden" "Dateitypen hinzufügen, die dein System vielleicht nicht kennt?" "Nein") ;;
        5) text=("Quale versione vuoi?" "per schemi di colore scuri" "per schemi di colore chiari" "Entrambe" "Cambia lingua" "Usare le icone adesso?" "Sì" "No, solo installarle" "Installato" "Icone applicate. Se un'app mostra ancora quelle vecchie, riaprila." "Sceglile in Impostazioni di sistema → Icone." "Impossibile installare le icone:" "sposta" "scegli" "esci" "Aggiungere tipi di file che il sistema forse non conosce?" "No") ;;
        6) text=("Którą wersję chcesz?" "do ciemnych schematów kolorów" "do jasnych schematów kolorów" "Obie" "Zmień język" "Użyć ikon teraz?" "Tak" "Nie, tylko zainstaluj" "Zainstalowano" "Ikony zastosowane. Jeśli aplikacja pokazuje stare, otwórz ją ponownie." "Wybierz je w Ustawienia systemowe → Ikony." "Nie udało się zainstalować ikon:" "ruch" "wybierz" "wyjdź" "Dodać typy plików, których system może nie znać?" "Nie") ;;
        7) text=("Hangi sürümü istiyorsunuz?" "koyu renk şemaları için" "açık renk şemaları için" "İkisi de" "Dili değiştir" "Simgeler şimdi kullanılsın mı?" "Evet" "Hayır, yalnızca kur" "Kuruldu" "Simgeler uygulandı. Bir uygulama eskileri gösteriyorsa yeniden açın." "Sistem Ayarları → Simgeler bölümünden seçin." "Simgeler kurulamadı:" "gezin" "seç" "çık" "Sisteminizin tanımayabileceği dosya türleri eklensin mi?" "Hayır") ;;
        8) text=("Какую версию установить?" "для тёмных цветовых схем" "для светлых цветовых схем" "Обе" "Сменить язык" "Использовать значки сейчас?" "Да" "Нет, только установить" "Установлено" "Значки применены. Если приложение показывает старые, откройте его заново." "Выберите их в Параметры системы → Значки." "Не удалось установить значки:" "перемещение" "выбор" "выход" "Добавить типы файлов, которых система может не знать?" "Нет") ;;
        9) text=("您想要哪个版本？" "适合深色配色方案" "适合浅色配色方案" "两个都要" "更改语言" "现在使用这些图标吗？" "是" "否，仅安装" "已安装" "图标已应用。如果某个应用仍显示旧图标，请重新打开它。" "请在 系统设置 → 图标 中选择。" "无法安装图标：" "移动" "选择" "退出" "添加系统可能还不认识的文件类型吗？" "否") ;;
        10) text=("どのバージョンにしますか？" "暗い配色向け" "明るい配色向け" "両方" "言語を変更" "今すぐアイコンを使いますか？" "はい" "いいえ、インストールのみ" "インストール済み" "アイコンを適用しました。古いアイコンが残るアプリは開き直してください。" "システム設定 → アイコン で選択してください。" "アイコンをインストールできませんでした：" "移動" "選択" "終了" "システムが未対応かもしれないファイル形式を追加しますか？" "いいえ") ;;
    esac
}

bold=$'\e[1m' dim=$'\e[38;2;127;140;141m' white=$'\e[38;2;252;252;252m'
green=$'\e[38;2;46;204;113m' red=$'\e[38;2;237;21;21m' blue=$'\e[38;2;61;174;233m' off=$'\e[0m'

stops=(61 174 233 26 188 156 120 214 75 253 188 75 233 100 140 155 89 182)
hue=()
for ((i = 0; i < 6; i++)); do
    for ((j = 0; j < 12; j++)); do
        color=
        for ((k = 0; k < 3; k++)); do
            a=${stops[i * 3 + k]} b=${stops[(i + 1) % 6 * 3 + k]}
            color+=";$((a + (b - a) * j / 12))"
        done
        hue+=($'\e[38;2'"${color}m")
    done
done

art=(
    "██████╗ ██████╗ ███████╗███████╗███████╗██╗███████╗██████╗ "
    "██╔══██╗██╔══██╗██╔════╝██╔════╝╚══███╔╝██║██╔════╝██╔══██╗"
    "██████╔╝██████╔╝█████╗  █████╗    ███╔╝ ██║█████╗  ██████╔╝"
    "██╔══██╗██╔══██╗██╔══╝  ██╔══╝   ███╔╝  ██║██╔══╝  ██╔══██╗"
    "██████╔╝██║  ██║███████╗███████╗███████╗██║███████╗██║  ██║"
    "╚═════╝ ╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚═╝╚══════╝╚═╝  ╚═╝"
)
phase=0

header() {
    local row x y=0
    screen=$'\e[H\e[K\n'
    for row in "${art[@]}"; do
        screen+="  $bold"
        for ((x = 0; x < ${#row}; x++)); do screen+=${hue[(x + y + phase) % 72]}${row:x:1}; done
        y=$((y + 2))
        screen+="$off"$'\e[K\n'
    done
    screen+="  ${dim}Breeze icons for KDE Plasma, expanded for 3rd-party apps$off"$'\e[K\n\e[K\n'
}

read_key() {
    local rest='' status=0
    IFS= read -rsn1 -t 0.12 key || status=$?
    if ((status > 128)); then
        phase=$(((phase + 1) % 72))
        return 1
    elif ((status)); then
        exit 1
    fi
    if [[ $key == $'\e' ]]; then
        read -rsn2 -t 0.05 rest || true
        key+=$rest
    fi
}

menu() {
    local title=$1 i color
    shift
    choice=0
    while true; do
        header
        screen+="  $bold$white$title$off"$'\e[K\n\e[K\n'
        for ((i = 0; i < $#; i++)); do
            color=${hue[(i * 6 + phase) % 72]}
            if ((i == choice)); then
                screen+="  $color$bold▌ ❯ ${*:i+1:1}$off"$'\e[K\n'
            else
                screen+="  $color▌$off   ${*:i+1:1}"$'\e[K\n'
            fi
        done
        printf '%s\e[K\n  %s\e[K\e[J' "$screen" "$dim↑ ↓ ${text[12]}   Enter ${text[13]}   q ${text[14]}$off"

        read_key || continue
        case $key in
            $'\e[A' | $'\eOA' | k) choice=$(((choice + $# - 1) % $#)) ;;
            $'\e[B' | $'\eOB' | j) choice=$(((choice + 1) % $#)) ;;
            [1-9]) if ((key <= $#)); then choice=$((key - 1)); fi ;;
            '') return ;;
            q | $'\e') exit 0 ;;
        esac
    done
}

choose_language() {
    local i color
    translate 0
    choice=0
    while true; do
        header
        screen+="  $bold${white}Choose your language$off"$'\e[K\n\e[K\n '
        for ((i = 0; i < ${#codes[@]}; i++)); do
            color=${hue[(i * 6 + phase) % 72]}
            if ((i == choice)); then
                screen+="$color$bold"$'\e[7m'" ${codes[i]} $off"
            else
                screen+="$color ${codes[i]} $off"
            fi
        done
        screen+=$'\e[K\n\e[K\n'"  ${hue[(choice * 6 + phase) % 72]}$bold❯ ${languages[choice]}$off"$'\e[K\n'
        printf '%s\e[K\n  %s\e[K\e[J' "$screen" "$dim← → ${text[12]}   Enter ${text[13]}   q ${text[14]}$off"

        read_key || continue
        case $key in
            $'\e[D' | $'\eOD' | $'\e[A' | $'\eOA' | h) choice=$(((choice + ${#codes[@]} - 1) % ${#codes[@]})) ;;
            $'\e[C' | $'\eOC' | $'\e[B' | $'\eOB' | l) choice=$(((choice + 1) % ${#codes[@]})) ;;
            '') break ;;
            q | $'\e') exit 0 ;;
        esac
    done
    translate "$choice"
}

bar() {
    local filled=$(($2 * 32 / $3)) x line=
    for ((x = 0; x < 32; x++)); do
        if ((x < filled)); then line+=${hue[(x * 2 + phase) % 72]}█; else line+=${dim}░; fi
    done
    printf '\r  %-6s%s %s%3d%%%s' "$1" "$line" "$white" $(($2 * 100 / $3)) "$off"
}

progress() {
    local label=$1 total=$2 count=0 line
    while IFS= read -r line; do
        if [[ $line == \'* ]] && ((++count % 400 == 0 && count < total)); then bar "$label" "$count" "$total"; fi
    done
}

copy() {
    local label=${1^} total error
    total=$(find "upstream/$1" upstream/breeze upstream/straight | wc -l)
    error=$(mktemp)
    bar "$label" 0 "$total"
    if ! build "$1" "$icons" 2> "$error" | progress "$label" "$total"; then
        printf '\r\e[K  %s\n\n%s\n' "$red✗ ${text[11]}$off" "$(< "$error")"
        exit 1
    fi
    bar "$label" "$total" "$total"
    printf '  %s\n' "$green✓ ${text[8]}$off"
}

add_types() {
    local mime=${icons%/icons}/mime
    if mkdir -p "$mime/packages" && cp mime/breezier.xml "$mime/packages/" && update-mime-database "$mime"; then
        printf '  %s\n' "$types  $green✓ ${text[8]}$off"
    else
        printf '  %s\n' "$red✗$off $types"
    fi
}

apply() {
    local tool
    for tool in /usr/libexec/plasma-changeicons /usr/lib/plasma-changeicons /usr/lib/*/libexec/plasma-changeicons; do
        if [[ -x $tool ]] && "$tool" "$name-$1" &> /dev/null; then
            dbus-send --session --type=signal /KIconLoader org.kde.KIconLoader.iconChanged int32:0 2> /dev/null || true
            return 0
        fi
    done
    return 1
}

trap 'printf "%s\e[?25h\n" "$off"' EXIT
trap 'exit 130' INT
printf '\e[?25l\e[2J'

choose_language
while true; do
    menu "${text[0]}" "Dark    $dim${text[1]}$off" "Light   $dim${text[2]}$off" "${text[3]}" "${text[4]}"
    case $choice in
        0) variants=(dark) ;;
        1) variants=(light) ;;
        2) variants=(dark light) ;;
        3) choose_language; continue ;;
    esac
    break
done

if ((${#variants[@]} == 2)); then
    menu "${text[5]}" "Dark" "Light" "${text[7]}"
    answers=(dark light "")
else
    menu "${text[5]}" "${text[6]}" "${text[7]}"
    answers=("${variants[0]}" "")
fi
use=${answers[choice]}

# Without the type, the icon of these files is never asked for
types=
if command -v update-mime-database > /dev/null; then
    mapfile -t globs < <(grep -oP 'pattern="\*\K[^"]+' mime/breezier.xml)
    types="${globs[*]:0:6} … +$((${#globs[@]} - 6))"
    menu "${text[15]}" "${text[6]}   $dim$types → ${icons%/icons}/mime$off" "${text[16]}"
    if ((choice)); then types=; fi
fi

header
printf '%s\e[J' "$screen"
mkdir -p "$icons"
for variant in "${variants[@]}"; do copy "$variant"; done
if [[ $types ]]; then add_types; fi
if [[ $use ]] && apply "$use"; then
    printf '\n  %s\n' "$green✓$off ${text[9]}"
else
    printf '\n  %s\n' "$blue→$off ${text[10]}"
fi
