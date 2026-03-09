#!/bin/bash

role="devops"

case $role in
    admin)
        echo "👑 Full access"
        ;;
    devops)
        echo "⚙️ Infrastructure access"
        ;;
    user)
        echo "👤 Limited access"
        ;;
    *)
        echo "🚫 Unknown role"
        ;;
esac

