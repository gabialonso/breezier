#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

name=breezier
data=${XDG_DATA_HOME:-$HOME/.local/share}
icons=$data/icons
desktop=${XDG_CURRENT_DESKTOP:-}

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

locale=${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}
export LC_ALL=C.UTF-8

codes=(ᴇɴ ᴇꜱ ᴘᴛ ꜰʀ ᴅᴇ ɪᴛ ᴘʟ ᴛʀ ʀᴜ ᴢʜ ᴊᴀ)
languages=(English Español "Português (Brasil)" Français Deutsch Italiano Polski Türkçe Русский 简体中文 日本語)

translate() {
    case $1 in
        0) text=("Install" "Update" "Uninstall" "Change language" "Quit" "Dark color scheme" "Light color scheme" "Installed" "Icons applied. If an app still shows the old ones, open it again." "Choose Breezier in your icon settings." "Could not install the icons:" "move" "choose" "quit" "Could not download the update. Installing the version in this folder." "Uninstall Breezier?" "Yes" "No" "Uninstalled" "File types") ;;
        1) text=("Instalar" "Actualizar" "Desinstalar" "Cambiar idioma" "Salir" "Esquema de color oscuro" "Esquema de color claro" "Instalado" "Íconos aplicados. Si alguna app muestra los anteriores, vuelve a abrirla." "Elige Breezier en la configuración de íconos." "No se pudieron instalar los íconos:" "mover" "elegir" "salir" "No se pudo descargar la actualización. Se instala la versión de esta carpeta." "¿Desinstalar Breezier?" "Sí" "No" "Desinstalado" "Tipos de archivo") ;;
        2) text=("Instalar" "Atualizar" "Desinstalar" "Mudar idioma" "Sair" "Esquema de cores escuro" "Esquema de cores claro" "Instalado" "Ícones aplicados. Se algum app ainda mostrar os antigos, abra-o de novo." "Escolha Breezier nas configurações de ícones." "Não foi possível instalar os ícones:" "mover" "escolher" "sair" "Não foi possível baixar a atualização. Instalando a versão desta pasta." "Desinstalar o Breezier?" "Sim" "Não" "Desinstalado" "Tipos de arquivo") ;;
        3) text=("Installer" "Mettre à jour" "Désinstaller" "Changer de langue" "Quitter" "Couleurs sombres" "Couleurs claires" "Installé" "Icônes appliquées. Si une application affiche encore les anciennes, rouvrez-la." "Choisissez Breezier dans les réglages des icônes." "Impossible d'installer les icônes :" "déplacer" "choisir" "quitter" "Impossible de télécharger la mise à jour. Installation de la version de ce dossier." "Désinstaller Breezier ?" "Oui" "Non" "Désinstallé" "Types de fichiers") ;;
        4) text=("Installieren" "Aktualisieren" "Deinstallieren" "Sprache ändern" "Beenden" "Dunkles Farbschema" "Helles Farbschema" "Installiert" "Symbole angewendet. Zeigt eine App noch die alten, öffne sie neu." "Wähle Breezier in den Symbol-Einstellungen." "Die Symbole konnten nicht installiert werden:" "bewegen" "wählen" "beenden" "Die Aktualisierung konnte nicht geladen werden. Die Version aus diesem Ordner wird installiert." "Breezier deinstallieren?" "Ja" "Nein" "Deinstalliert" "Dateitypen") ;;
        5) text=("Installa" "Aggiorna" "Disinstalla" "Cambia lingua" "Esci" "Schema di colori scuro" "Schema di colori chiaro" "Installato" "Icone applicate. Se un'app mostra ancora quelle vecchie, riaprila." "Scegli Breezier nelle impostazioni delle icone." "Impossibile installare le icone:" "sposta" "scegli" "esci" "Impossibile scaricare l'aggiornamento. Installo la versione di questa cartella." "Disinstallare Breezier?" "Sì" "No" "Disinstallato" "Tipi di file") ;;
        6) text=("Zainstaluj" "Zaktualizuj" "Odinstaluj" "Zmień język" "Wyjdź" "Ciemny schemat kolorów" "Jasny schemat kolorów" "Zainstalowano" "Ikony zastosowane. Jeśli aplikacja pokazuje stare, otwórz ją ponownie." "Wybierz Breezier w ustawieniach ikon." "Nie udało się zainstalować ikon:" "ruch" "wybierz" "wyjdź" "Nie udało się pobrać aktualizacji. Instaluję wersję z tego folderu." "Odinstalować Breezier?" "Tak" "Nie" "Odinstalowano" "Typy plików") ;;
        7) text=("Kur" "Güncelle" "Kaldır" "Dili değiştir" "Çık" "Koyu renk şeması" "Açık renk şeması" "Kuruldu" "Simgeler uygulandı. Bir uygulama eskileri gösteriyorsa yeniden açın." "Simge ayarlarından Breezier'i seçin." "Simgeler kurulamadı:" "gezin" "seç" "çık" "Güncelleme indirilemedi. Bu klasördeki sürüm kuruluyor." "Breezier kaldırılsın mı?" "Evet" "Hayır" "Kaldırıldı" "Dosya türleri") ;;
        8) text=("Установить" "Обновить" "Удалить" "Сменить язык" "Выход" "Тёмная цветовая схема" "Светлая цветовая схема" "Установлено" "Значки применены. Если приложение показывает старые, откройте его заново." "Выберите Breezier в настройках значков." "Не удалось установить значки:" "перемещение" "выбор" "выход" "Не удалось загрузить обновление. Устанавливается версия из этой папки." "Удалить Breezier?" "Да" "Нет" "Удалено" "Типы файлов") ;;
        9) text=("安装" "更新" "卸载" "更改语言" "退出" "深色配色方案" "浅色配色方案" "已安装" "图标已应用。如果某个应用仍显示旧图标，请重新打开它。" "请在图标设置中选择 Breezier。" "无法安装图标：" "移动" "选择" "退出" "无法下载更新。将安装此文件夹中的版本。" "要卸载 Breezier 吗？" "是" "否" "已卸载" "文件类型") ;;
        10) text=("インストール" "更新" "アンインストール" "言語を変更" "終了" "暗い配色" "明るい配色" "インストール済み" "アイコンを適用しました。古いアイコンが残るアプリは開き直してください。" "アイコン設定で Breezier を選択してください。" "アイコンをインストールできませんでした：" "移動" "選択" "終了" "更新をダウンロードできませんでした。このフォルダーの版をインストールします。" "Breezier をアンインストールしますか？" "はい" "いいえ" "アンインストールしました" "ファイル形式") ;;
    esac
}

prefixes=(en es pt fr de it pl tr ru zh ja)
lang=0
for i in "${!prefixes[@]}"; do
    if [[ $locale == "${prefixes[i]}"* ]]; then lang=$i; fi
done
lang=${BREEZIER_LANG:-$lang}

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
        printf '%s\e[K\n  %s\e[K\e[J' "$screen" "$dim↑ ↓ ${text[11]}   Enter ${text[12]}   q ${text[13]}$off"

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
    choice=$lang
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
        printf '%s\e[K\n  %s\e[K\e[J' "$screen" "$dim← → ${text[11]}   Enter ${text[12]}   q ${text[13]}$off"

        read_key || continue
        case $key in
            $'\e[D' | $'\eOD' | $'\e[A' | $'\eOA' | h) choice=$(((choice + ${#codes[@]} - 1) % ${#codes[@]})) ;;
            $'\e[C' | $'\eOC' | $'\e[B' | $'\eOB' | l) choice=$(((choice + 1) % ${#codes[@]})) ;;
            '') break ;;
            q | $'\e') exit 0 ;;
        esac
    done
    lang=$choice
    translate "$lang"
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
        printf '\r\e[K  %s\n\n%s\n' "$red✗ ${text[10]}$off" "$(< "$error")"
        exit 1
    fi
    bar "$label" "$total" "$total"
    printf '  %s\n' "$green✓ ${text[7]}$off"
}

add_types() {
    local mime=$data/mime
    command -v update-mime-database > /dev/null || return 0
    if mkdir -p "$mime/packages" && cp mime/breezier.xml "$mime/packages/" && update-mime-database "$mime"; then
        printf '  %s\n' "${text[19]}  $green✓ ${text[7]}$off"
    else
        printf '  %s\n' "$red✗$off ${text[19]}"
    fi
}

# The portal answers on every desktop. Without a preference, Plasma's window color decides
scheme() {
    local reply rgb r g b
    reply=$(gdbus call --session --timeout 2 --dest org.freedesktop.portal.Desktop --object-path /org/freedesktop/portal/desktop \
        --method org.freedesktop.portal.Settings.Read org.freedesktop.appearance color-scheme 2> /dev/null) || reply=
    case $reply in
        *'uint32 1'*) echo dark && return ;;
        *'uint32 2'*) echo light && return ;;
    esac
    rgb=$(kreadconfig6 --file kdeglobals --group Colors:Window --key BackgroundNormal 2> /dev/null) || rgb=
    if [[ $rgb == *,*,* ]]; then
        IFS=, read -r r g b _ <<< "$rgb"
        if ((r * 3 + g * 6 + b < 1280)); then echo dark; else echo light; fi
    elif [[ $reply ]]; then
        echo light
    else
        echo dark
    fi
}

current_theme() {
    case $desktop in
        *KDE*) kreadconfig6 --file kdeglobals --group Icons --key Theme ;;
        *XFCE*) xfconf-query -c xsettings -p /Net/IconThemeName ;;
        *Cinnamon* | *MATE* | *GNOME* | *Budgie* | *Unity* | *Pantheon*) gsettings get "$(settings_schema)" icon-theme | tr -d "'" ;;
    esac 2> /dev/null || true
}

settings_schema() {
    case $desktop in
        *Cinnamon*) echo org.cinnamon.desktop.interface ;;
        *MATE*) echo org.mate.interface ;;
        *) echo org.gnome.desktop.interface ;;
    esac
}

set_theme() {
    local tool
    case $desktop in
        *KDE*)
            for tool in /usr/libexec/plasma-changeicons /usr/lib/plasma-changeicons /usr/lib/*/libexec/plasma-changeicons; do
                if [[ -x $tool ]] && { [[ $(current_theme) == "$1" ]] || "$tool" "$1" &> /dev/null; }; then
                    dbus-send --session --type=signal /KIconLoader org.kde.KIconLoader.iconChanged int32:0 2> /dev/null || true
                    return 0
                fi
            done
            return 1
            ;;
        *XFCE*) xfconf-query -c xsettings -p /Net/IconThemeName -s "$1" ;;
        *Cinnamon* | *MATE* | *GNOME* | *Budgie* | *Unity* | *Pantheon*) gsettings set "$(settings_schema)" icon-theme "$1" ;;
        *) return 1 ;;
    esac 2> /dev/null
}

start_screen() {
    header
    printf '%s\e[J' "$screen"
}

install_theme() {
    local variant look
    look=$(scheme)
    start_screen
    if [[ ${BREEZIER_OFFLINE:-} ]]; then printf '  %s\n\n' "$red✗$off ${text[14]}"; fi
    mkdir -p "$icons"
    for variant in dark light; do copy "$variant"; done
    add_types
    if set_theme "$name-$look"; then
        printf '\n  %s\n' "$green✓$off ${text[8]}"
    else
        printf '\n  %s\n' "$blue→$off ${text[9]}"
    fi
}

# The installer that git brings does the rest
update() {
    local offline=
    start_screen
    git pull --ff-only --quiet &> /dev/null || offline=1
    BREEZIER_LANG=$lang BREEZIER_OFFLINE=$offline exec ./install.sh --install
}

uninstall() {
    local fallback=Adwaita mime=$data/mime
    if [[ $desktop == *KDE* ]]; then
        fallback=breeze
        if [[ $(scheme) == dark ]]; then fallback=breeze-dark; fi
    fi
    if [[ $(current_theme) == "$name"-* ]]; then set_theme "$fallback" || true; fi
    rm -rf "$icons/$name-dark" "$icons/$name-light"
    if [[ -e $mime/packages/breezier.xml ]]; then
        rm "$mime/packages/breezier.xml"
        update-mime-database "$mime" || true
    fi
    start_screen
    printf '  %s\n' "$green✓$off ${text[18]}"
}

trap 'printf "%s\e[?25h\n" "$off"' EXIT
trap 'exit 130' INT
printf '\e[?25l\e[2J'

translate "$lang"
if [[ ${1:-} == --install ]]; then
    install_theme
    exit
fi

while true; do
    actions=(install) labels=("${text[0]}")
    if [[ -d $icons/$name-dark || -d $icons/$name-light ]]; then
        if [[ -d .git ]] && command -v git > /dev/null; then actions=(update) labels=("${text[1]}"); fi
        actions+=(uninstall) labels+=("${text[2]}")
    fi
    actions+=(choose_language quit) labels+=("${text[3]}" "${text[4]}")
    title=${text[5]}
    if [[ $(scheme) == light ]]; then title=${text[6]}; fi

    menu "$title" "${labels[@]}"
    case ${actions[choice]} in
        install) install_theme ;;
        update) update ;;
        uninstall)
            menu "${text[15]}" "${text[17]}" "${text[16]}"
            if ((!choice)); then continue; fi
            uninstall
            ;;
        choose_language)
            choose_language
            continue
            ;;
    esac
    break
done
