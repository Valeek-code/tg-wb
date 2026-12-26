import asyncio
import logging

from bot.bot import bot, dp
from bot.handlers import router as user_router
from bot.admin_handlers import router as admin_router

logging.basicConfig(level=logging.INFO)

async def main():
    # Подключаем роутеры
    dp.include_router(admin_router)
    dp.include_router(user_router)

    # Запуск polling
    await dp.start_polling(bot)

if __name__ == "__main__":
    asyncio.run(main())