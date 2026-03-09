#!/bin/bash

path="demo.sh"

case $path in
    *.sh)
        echo "🐚 Shell Script file"
        ;;
    *.txt)
        echo "📄 Text file"
        ;;
    *)
        echo "📦 Other file type"
        ;;
esac

