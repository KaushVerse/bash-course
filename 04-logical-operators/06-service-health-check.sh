#!/bin/bash

systemctl is-active nginx && echo "🟢 Nginx running" || echo "🔴 Nginx down"

