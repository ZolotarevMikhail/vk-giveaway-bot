# vk-giveaway-bot: контейнер с бот-розыгрышем ВКонтакте.
# Данные (SQLite) живут в ./data на хосте — пересборка их не трогает.
FROM python:3.11-slim

WORKDIR /app

# Сначала зависимости — кэшируются, пока requirements.txt не меняется
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Код без тестов и ключей
COPY bot.py config.py giveaway_db.py vk_api_client.py vk_longpoll.py ./

CMD ["python", "vk_longpoll.py"]
