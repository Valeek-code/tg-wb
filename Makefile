# ==============================================================================
# Переменные
# ==============================================================================
PYTHON := poetry run python
POETRY := poetry
SRC := src
MAIN := $(SRC)/main.py

# Цвета для вывода
GREEN := \033[0;32m
YELLOW := \033[0;33m
RED := \033[0;31m
NC := \033[0m

.PHONY: help install install-dev run lint format clean env check-deps shell

# ==============================================================================
# Справка
# ==============================================================================
help:
	@echo "$(GREEN)Доступные команды:$(NC)"
	@echo "  $(YELLOW)make install$(NC)        — установить зависимости через Poetry"
	@echo "  $(YELLOW)make install-dev$(NC)    — установить зависимости + dev-инструменты"
	@echo "  $(YELLOW)make run$(NC)            — запустить бота"
	@echo "  $(YELLOW)make lint$(NC)           — проверить код линтером (ruff)"
	@echo "  $(YELLOW)make format$(NC)         — отформатировать код (ruff format)"
	@echo "  $(YELLOW)make shell$(NC)          — открыть Poetry shell"
	@echo "  $(YELLOW)make check-deps$(NC)     — проверить зависимости"
	@echo "  $(YELLOW)make env$(NC)            — создать .env из .env.example"
	@echo "  $(YELLOW)make clean$(NC)          — очистить кэш и временные файлы"

# ==============================================================================
# Установка зависимостей
# ==============================================================================
install:
	@echo "$(GREEN)Установка зависимостей...$(NC)"
	$(POETRY) install --no-root

install-dev:
	@echo "$(GREEN)Установка зависимостей + dev-инструменты...$(NC)"
	$(POETRY) install --no-root --with dev

# ==============================================================================
# Запуск
# ==============================================================================
run:
	@echo "$(GREEN)Запуск бота...$(NC)"
	$(PYTHON) $(MAIN)

shell:
	$(POETRY) shell

# ==============================================================================
# Линтинг и форматирование
# ==============================================================================
lint:
	@echo "$(GREEN)Проверка кода...$(NC)"
	$(POETRY) run ruff check $(SRC)

format:
	@echo "$(GREEN)Форматирование кода...$(NC)"
	$(POETRY) run ruff format $(SRC)
	$(POETRY) run ruff check --fix $(SRC)

# ==============================================================================
# Окружение
# ==============================================================================
env:
	@if [ ! -f .env ]; then \
		cp .env.example .env && echo "$(GREEN).env создан из .env.example$(NC)"; \
	else \
		echo "$(YELLOW).env уже существует$(NC)"; \
	fi

check-deps:
	@echo "$(GREEN)Проверка зависимостей...$(NC)"
	$(POETRY) show

# ==============================================================================
# Очистка
# ==============================================================================
clean:
	@echo "$(GREEN)Очистка...$(NC)"
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete 2>/dev/null || true
	rm -rf .ruff_cache .pytest_cache .mypy_cache 2>/dev/null || true
	@echo "$(GREEN)Готово.$(NC)"