#!/bin/bash

# Убиваем все предыдущие процессы polybar
killall -q polybar

# Ждем завершения процессов
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# Запускаем polybar с указанием конфига
polybar -c ~/.config/polybar/config.ini top &

