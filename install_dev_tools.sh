#!/bin/bash

echo "=== Installing dev tools ==="

# Docker
if command -v docker &> /dev/null
then
    echo "Docker already installed"
else
    echo "Installing Docker..."
    sudo apt-get update -y
    sudo apt-get install -y docker.io
fi

# Docker Compose
if command -v docker-compose &> /dev/null
then
    echo "Docker Compose already installed"
else
    echo "Installing Docker Compose..."
    sudo apt-get install -y docker-compose
fi

# Python
if command -v python3 &> /dev/null
then
    echo "Python already installed"
else
    echo "Installing Python..."
    sudo apt-get install -y python3 python3-pip
fi

# Django
if python3 -m django --version &> /dev/null
then
    echo "Django already installed"
else
    echo "Installing Django..."
    pip3 install django
fi

echo "=== Done ==="