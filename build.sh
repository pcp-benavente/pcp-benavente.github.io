#!/bin/sh
# Junta as três partes do código em index.html
cd "$(dirname "$0")"
cat src/head.html src/script.html src/tail.html > index.html
echo "index.html actualizado"
