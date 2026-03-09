#!/bin/bash

age=25
citizen="yes"

if [ $age -ge 18 ] && [ "$citizen" == "yes" ]
then
    echo "🗳️ You can vote"
else
    echo "❌ You cannot vote"
fi

