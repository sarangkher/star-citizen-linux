#!/bin/bash

echo "🚀 Starting Star Citizen System Optimization..."

# 1. Set CPU to Performance Mode
# This prevents the Sandy Bridge architecture from 'downclocking' during low-load scenes
sudo cpupower frequency-set -g performance

# 2. Increase Memory Map Count (Crucial for Star Citizen/Wine)
sudo sysctl -w vm.max_map_count=16777216

# 3. Clear NVIDIA Shader Cache
# This forces the game to rebuild shaders, fixing common graphical stutters
rm -rf ~/.nv/GLCache/*

# 4. Optimize GPU (If using proprietary drivers)
nvidia-settings -a "[gpu:0]/GPUPowerMizerMode=1"

echo "✅ Optimization complete. Launching Star Citizen..."
# Adjust the path below to your actual Lutris/Steam launch command
# lutris lutris:rungameid/your-game-id
