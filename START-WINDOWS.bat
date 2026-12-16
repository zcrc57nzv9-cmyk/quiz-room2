@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js не найден. Установи Node.js 20 или новее: https://nodejs.org/
  pause
  exit /b 1
)
if not exist ".env" (
  copy ".env.example" ".env" >nul
  echo.
  echo Создан файл .env.
  echo Открой его в Блокноте и вставь OPENAI_API_KEY вместо your_api_key_here.
  echo Сохрани файл, затем снова запусти START-WINDOWS.bat.
  start notepad ".env"
  pause
  exit /b 0
)
if not exist "node_modules" (
  echo Устанавливаем необходимые компоненты. Это делается только один раз...
  call npm install
  if errorlevel 1 (
    echo Не удалось установить компоненты. Проверь подключение к интернету.
    pause
    exit /b 1
  )
)
echo Запускаем QUIZ ROOM...
call npm start
pause
