#!/bin/bash

if [[ $(find . -iname "access.log" | wc -l) -eq 0 ]]; then
    exit 1
fi

echo "=== Топ-3 активных IP ==="

cat access.log | awk '{print $1}' | sort -r | uniq -c | awk '{print $2 ": " $1 " запросов"}'

echo "=== Статистика по методам ==="

cat access.log | awk '{print $6}' | sed 's/"//g' | sort | uniq -c | sort -r | awk '{print $2 ": " $1}'

echo "=== Найдено ошибок (4xx-5xx) ==="

cat access.log | awk '$9 >= 400 && $9 <= 599 {print}' >> errors.log

wc -l errors.log | awk '{print "Строки с ошибками сохранены в файл errors.log (" $1, "записей)"}'


