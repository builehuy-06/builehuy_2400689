#!/bin/bash

FILE="$HOME/tensv_masv/Linux/baiso1/tonghop.csv"

echo -n "Nhap tu can tim: "
read tu

if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file $FILE"
    exit 1
fi

count=$(grep -o -i -w -- "$tu" "$FILE" | wc -l)

if [ "$count" -eq 0 ]; then
    echo "file tonghop.csv khong chua tu do"
else
    echo "Tu '$tu' xuat hien $count lan trong file tonghop.csv"
fi
