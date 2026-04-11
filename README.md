# Temperature & Humidity Monitoring System (MCU + LCD)
## Overview

This project implements a temperature and humidity monitoring system using a microcontroller (MCU), a sensor module, and an LCD display.

The system periodically samples sensor data, applies noise filtering (e.g., Kalman filter), and updates the display based on configurable timing and threshold conditions.

## Features
Sensor sampling every 1 second
Noise reduction using Kalman Filter
Configurable display update interval (default: 5 seconds)
## Threshold-based update:
Temperature: ±2°C
Humidity: ±2%
Real-time display on LCD
## Hardware Requirements
MCU: STM32F401RE
Temperature & Humidity Sensor: Si7020  
## System Architecture
Sensor → MCU → LCD
