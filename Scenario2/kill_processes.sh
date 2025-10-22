#!/bin/bash

# Find and kill processes that start with "python3 SMR"
processes=$(pgrep -f "^python3 SMR")

if [ -n "$processes" ]; then
    echo "Found the following processes to kill:"
    echo "$processes"
    echo "Killing processes..."
    kill $processes
    echo "Processes terminated."
else
    echo "No processes starting with 'python3 SMR' were found."
fi
