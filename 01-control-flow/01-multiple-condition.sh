#!/bin/bash

marks=75

if [ $marks -ge 90 ]
then
    echo "🏆 Grade A"
elif [ $marks -ge 60 ]
then
    echo "🥈 Grade B"
else
    echo "❌ Fail"
fi

