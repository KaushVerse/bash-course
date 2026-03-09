#!/bin/bash

ping -c 1 twosouls.kaushverse.com > /dev/null

if [ $? -eq 0 ]
then
    echo "🌐 Internet Connected"
elif [ $? -eq 1 ]
then
    echo "❌ No Internet"
else
    echo "⚠️ Unknown error"
fi

