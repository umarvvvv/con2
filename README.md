# Task Management API

Простой REST API для управления задачами на Django + Django REST Framework.

## Требования

- Python 3.8+
- pip

## Установка

### 1. Клонируйте репозиторий
```bash
git clone <repository-url>
cd <project-folder>
```

### 2. Создайте виртуальное окружение
```bash
python -m venv venv
```

### 3. Активируйте виртуальное окружение

**Windows (PowerShell):**
```bash
venv\Scripts\Activate.ps1
```

**Windows (CMD):**
```bash
venv\Scripts\activate.bat
```

**Linux/Mac:**
```bash
source venv/bin/activate
```

### 4. Установите зависимости
```bash
pip install -r requirements.txt
```

### 5. Создайте файл .env
```bash
cp .env.example .env
```
Отредактируйте `.env` файл и установите необходимые значения.

### 6. Выполните миграции
```bash
python manage.py migrate
```

### 7. Создайте суперпользователя (опционально)
```bash
python manage.py createsuperuser
```

### 8. Запустите сервер разработки
```bash
python manage.py runserver
```

Сервер будет доступен по адресу: `http://127.0.0.1:8000/`

## API Endpoints

- **GET** `/api/ping/` - Проверка статуса API
- **GET** `/api/docs/` - Swagger документация
- **GET** `/api/schema/` - OpenAPI схема
- **GET/POST** `/api/tasks/` - Получить все задачи / Создать задачу
- **GET/PUT/DELETE** `/api/tasks/<id>/` - Получить/Обновить/Удалить задачу
- **GET** `/api/users/<user_id>/tasks/` - Получить задачи конкретного пользователя

## Структура проекта

```
.
├── core/                 # Основная конфигурация Django
│   ├── settings.py      # Параметры проекта
│   ├── urls.py          # Маршруты проекта
│   └── wsgi.py
├── tasks/               # Приложение управления задачами
│   ├── models.py        # Модели БД
│   ├── serializers.py   # Сериализаторы DRF
│   ├── views.py         # Представления API
│   ├── permissions.py   # Кастомные права доступа
│   └── migrations/      # Миграции БД
├── manage.py            # Утилита управления Django
├── requirements.txt     # Зависимости проекта
├── .env.example         # Пример файла переменных окружения
└── README.md            # Этот файл
```

## Аутентификация

API использует Token Authentication. Для получения токена нужно:

1. Создать пользователя через `/admin/` или `python manage.py createsuperuser`
2. Отправить POST запрос на `/api-auth/login/` с учетными данными

## Разработка

### Запуск тестов
```bash
python manage.py test
```

### Создание новой миграции
```bash
python manage.py makemigrations
```

### Применение миграций
```bash
python manage.py migrate
```

## Лицензия

MIT
