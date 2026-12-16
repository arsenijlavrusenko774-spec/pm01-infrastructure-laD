#!/bin/bash
# check-service.sh — проверка ресурса /opt/pm01-s2/status.txt для LT-22

FILE="/opt/pm01-s2/status.txt"
EXPECTED="unit=LT-22"

if [ ! -f "$FILE" ]; then
    echo "FAIL: файл $FILE не найден"
    exit 1
fi

if grep -q "^${EXPECTED}$" "$FILE"; then
    echo "OK: ресурс содержит $EXPECTED"
    exit 0
else
    echo "FAIL: строка $EXPECTED не найдена в $FILE"
    exit 1
fi
