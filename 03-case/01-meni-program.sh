#!/bin/bash

echo "Choose option:"
echo "1) Tea"
echo "2) Coffee"
echo "3) Juice"
read choice

case $choice in
    1)
        echo "☕ Tea selected"
        ;;
    2)
        echo "🍵 Coffee selected"
        ;;
    3)
        echo "🧃 Juice selected"
        ;;
    *)
        echo "❌ Invalid option"
        ;;
esac

