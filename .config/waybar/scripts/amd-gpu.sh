#!/bin/bash

# Автоматически находим карту AMD (обычно card0 или card1)
CARD_PATH=$(dirname $(grep -l "0x1002" /sys/class/drm/card*/device/vendor | head -n 1))

# Если карта не найдена, выходим
[ -z "$CARD_PATH" ] && exit 1

# Читаем загрузку GPU (%)
BUSY=$(cat "$CARD_PATH/gpu_busy_percent")

# Читаем VRAM и переводим из байт в гигабайты
VRAM_USED=$(awk '{printf "%.1f", $1/1024/1024/1024}' "$CARD_PATH/mem_info_vram_used")
VRAM_TOTAL=$(awk '{printf "%.1f", $1/1024/1024/1024}' "$CARD_PATH/mem_info_vram_total")

# Читаем температуру (ищем датчик edge или junction в hwmon)
TEMP_RAW=$(cat "$CARD_PATH"/hwmon/hwmon*/temp1_input 2>/dev/null | head -n 1)
TEMP=$((TEMP_RAW / 1000))

# Выводим JSON для Waybar
echo "{\"text\": \"   ${BUSY}%\", \"tooltip\": \"GPU: ${BUSY}%\nVRAM: ${VRAM_USED} / ${VRAM_TOTAL} GB\nTemp: ${TEMP}°C\"}"
