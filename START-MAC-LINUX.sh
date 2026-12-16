#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
if ! command -v node >/dev/null 2>&1; then
  echo "Установи Node.js 20 или новее: https://nodejs.org/"
  exit 1
fi
if [ ! -f .env ]; then
  cp .env.example .env
  echo "Создан .env. Добавь туда OPENAI_API_KEY и запусти скрипт снова."
  exit 0
fi
[ -d node_modules ] || npm install
npm start
