#!/bin/bash

# Скрипт для быстрой установки проекта на Linux/Mac

echo "Создание виртуального окружения..."
python3 -m venv venv

echo "Активация виртуального окружения..."
source venv/bin/activate

echo "Установка зависимостей..."
pip install -r requirements.txt

echo "Копирование файла .env..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo "Создан файл .env - отредактируйте его перед запуском!"
fi

echo "Выполнение миграций..."
python manage.py migrate

echo ""
echo "========================================"
echo "Установка завершена!"
echo "========================================"
echo ""
echo "Чтобы запустить сервер, выполните:"
echo "python manage.py runserver"
echo ""
echo "Документация API будет доступна по адресу:"
echo "http://127.0.0.1:8000/api/docs/"
echo ""
