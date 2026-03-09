#!/bin/bash

day="sunday"

if [ "$day" == "saturday" ] || [ "$day" == "sunday" ]
then
    echo "🎉 Weekend!"
else
    echo "💼 Working day"
fi

