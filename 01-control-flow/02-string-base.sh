#!/bin/bash

role="devops"

if [ "$role" == "admin" ]
then
    echo "👑 Full access"
elif [ "$role" == "devops" ]
then
    echo "⚙️ Infra access"
elif [ "$role" == "user" ]
then
    echo "👤 Limited access"
else
    echo "🚫 Unknown role"
fi

