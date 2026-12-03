# ShoeShop — система оформления заказов обуви

Учебный проект: десктопное приложение для просмотра каталога обуви и оформления заказов.

## Возможности
- просмотр каталога моделей обуви с ценой, скидкой и наличием;
- сортировка, фильтрация и поиск товаров;
- оформление заказа пользователем после входа в аккаунт c логином и паролем;
- управление заказами (менеджер и администратор).

## Требования
- Python 3.10 (или выше)
- PostgreSQL 14
- библиотеки из файла `requirements.txt`

## Установка и запуск
1. Клонировать репозиторий:
   `git clone https://github.com/Sofka-12/shoestore.git`
2. Создать виртуальное окружение и установить зависимости:
   - `python -m venv venv`
   - `venv\Scripts\activate` (для Windows)
   - `pip install -r requirements.txt`
3. Создать базу данных в PostgreSQL и загрузить в неё скрипт со структурой БД.
4. Скопировать файл `config.ini.example` в `config.ini` и указать свои реальные параметры подключения к БД.
5. Запустить приложение: `python main.py`

## Структура репозитория
- `app/` — модули приложения (окна интерфейса)
- `images/` — изображения, логотипы, ресурсы
- `database.py` — модуль подключения к базе данных
- `main.py` — точка входа в приложение
- `style.css` — стили оформления интерфейса

## База данных
В проекте используется база данных PostgreSQL.
Основные таблицы:
- `products` (товары)
- `orders` (заказы)
- `users` (пользователи)

## Запуск PostgreSQL через Docker Compose
Для запуска базы данных используется Docker Compose.

**Предварительные требования:** установленный и запущенный Docker Desktop.

**Инструкция:**
1. Скопируйте `.env.example` в `.env` и укажите свой пароль в `POSTGRES_PASSWORD`.
2. Запустите контейнеры: `docker compose up -d`.
3. Импортируйте базу (из корня проекта):
   `docker compose cp shoe_store.sql db:/tmp/shoe_store.sql`
   `docker compose exec db psql -v ON_ERROR_STOP=1 -U shoe_user -d shoe_store -f /tmp/shoe_store.sql`
4. Приложение подключается к базе по адресу `localhost:5433`.
5. Для остановки: `docker compose stop`.

## Постоянное хранение и сети
Для сохранения данных базы данных используется именованный том `db_data`. 
- **Резервное копирование:** `docker compose exec db pg_dump -U shoe_user -d shoe_store -f /tmp/backup.sql`, затем `docker compose cp db:/tmp/backup.sql ./backups/`.
- **Восстановление:** `docker compose exec db psql -v ON_ERROR_STOP=1 -U shoe_user -d shoe_store -f /tmp/restore.sql`.
- **Сеть:** Сервисы объединены в пользовательскую сеть `shoe-backend`. Контейнер `db` доступен из Windows по адресу `127.0.0.1:5433`, а из контейнера `db-check` — по имени `db:5432`.
- **Внимание:** Не выполняйте команду `docker compose down -v`, так как она удаляет именованные тома и приводит к потере данных!