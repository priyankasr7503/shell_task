#!/bin/bash

URL="https://guvi.in"

CODE=$(curl -s -o /dev/null -w "%{http_code}" $URL)

echo "HTTP Status Code: $CODE"

if [ "$CODE" -eq 200 ]; then
    echo "SUCCESS: Website is reachable"
else
    echo "FAILURE: Website returned error"
fi

