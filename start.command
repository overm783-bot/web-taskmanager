#!/bin/bash
cd "$(dirname "$0")" || exit 1
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin"
if ! node -e 'process.exit(parseInt(process.versions.node) >= 24 ? 0 : 1)' 2>/dev/null; then
  echo 'Установите Node.js 24 или новее с https://nodejs.org/en/download и запустите файл снова.'
  read -r -p 'Нажмите Enter для выхода.'
  exit 1
fi
node TaskList/server.mjs --open || read -r -p 'Проверьте ошибку выше. Нажмите Enter для выхода.'
