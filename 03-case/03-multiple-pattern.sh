#!/bin/bash

char="y"

case $char in
    y|Y)
        echo "✅ Yes"
        ;;
    n|N)
        echo "❌ No"
        ;;
    *)
        echo "❓ Invalid input"
        ;;
esac

