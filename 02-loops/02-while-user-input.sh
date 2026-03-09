#!/bin/bash

read -p "Enter password: " pass

while [ "$pass" != "admin" ]
do
  echo "❌ Wrong password"
  read -p "Enter again: " pass
done

echo "✅ Access Granted"

