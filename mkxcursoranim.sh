#!/bin/bash
# mkxcursoranim.sh <tema> <tipo> <fichero.gif>
# Genera un cursor animado X11 desde un GIF

set -e

if [ $# -ne 3 ]; then
    echo "Uso: $0 <tema> <tipo_cursor> <fichero.gif>"
    exit 1
fi

TEMA="$1"
CURSOR_NAME="$2"
GIF="$3"

# directorios destino
DEST="$HOME/.icons/$TEMA/cursors"
mkdir -p "$DEST"

# directorio temporal
TMPDIR=/tmp/icons


# extraer frames con flip horizontal
convert "$GIF" -coalesce -resize 32x32 -flop "$TMPDIR/frame_%04d.png"


CURSOR_DESC=$(mktemp)
DELAY=100
echo "SI"
for i in $(seq 0 35); do
echo "FRAME"
    f="$TMPDIR/frame_$(printf "%04d" $i).png"
    echo "32 2 20 $f $DELAY" >> "$CURSOR_DESC"
done

echo "SI2 xcursorgen $CURSOR_DESC $DEST/$CURSOR_NAME"
xcursorgen "$CURSOR_DESC" "$DEST/$CURSOR_NAME"
echo "SI3"
rm "$CURSOR_DESC"



# crear index.theme si no existe
INDEX="$HOME/.icons/$TEMA/index.theme"
if [ ! -f "$INDEX" ]; then
cat > "$INDEX" <<EOF
[Icon Theme]
Name=$TEMA
Comment=Cursor animado generado automáticamente
Inherits=default
EOF
fi

echo "✅ Cursor animado '$CURSOR_NAME' creado en $DEST"
