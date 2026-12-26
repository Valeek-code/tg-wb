from aiogram import Router, F
from aiogram.filters import Command
from aiogram.types import Message, FSInputFile
from pathlib import Path

from .keyboards import main_menu_keyboard, inline_confirm_keyboard

router = Router()

# Путь к папке res относительно src/
RES_DIR = Path(__file__).resolve().parent.parent.parent / "res"

@router.message(Command("start"))
async def start_handler(message: Message):
    await message.answer(
        "Привет! Выберите действие:",
        reply_markup=main_menu_keyboard()
    )

@router.message(F.text == "📷 Отправить фото")
async def send_photo_handler(message: Message):
    photo_path = RES_DIR / "images" / "welcome.jpg"
    if photo_path.exists():
        photo = FSInputFile(photo_path)
        await message.answer_photo(
            photo,
            caption="Вот пример изображения из папки res/",
            reply_markup=inline_confirm_keyboard()
        )
    else:
        await message.answer("Файл не найден.")

@router.callback_query(F.data == "confirm_yes")
async def confirm_yes_handler(callback):
    await callback.message.answer("Вы подтвердили.")
    await callback.answer()

@router.callback_query(F.data == "confirm_no")
async def confirm_no_handler(callback):
    await callback.message.answer("Вы отменили.")
    await callback.answer()