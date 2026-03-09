#!/bin/bash

os=$(uname)

case $os in
    Linux)
        echo "🐧 Linux OS detected"
        ;;
    Darwin)
        echo "🍎 macOS detected"
        ;;
    *)
        echo "🖥️ Unknown OS"
        ;;
esac

