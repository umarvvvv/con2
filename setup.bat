@echo off
REM Скрипт для быстрой установки проекта на Windows

echo Создание виртуального окружения...
python -m venv venv

echo Активация виртуального окружения...
call venv\Scripts\activate.bat

echo Установка зависимостей...
pip install -r requirements.txt

echo Копирование файла .env...
if not exist .env (
    copy .env.example .env
    echo Создан файл .env - отредактируйте его перед запуском!
)

echo Выполнение миграций...
python manage.py migrate

echo.
echo ========================================
echo Установка завершена!
echo ========================================
echo.
echo Чтобы запустить сервер, выполните:
echo python manage.py runserver
echo.
echo Документация API будет доступна по адресу:
echo http://127.0.0.1:8000/api/docs/
echo.
