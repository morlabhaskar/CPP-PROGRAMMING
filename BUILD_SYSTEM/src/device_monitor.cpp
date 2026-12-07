
#include "device_monitor.h"
#include "logger.h"

#include <iostream>
#include <cmath>

DeviceMonitor::DeviceMonitor()
{
    totalReadings = 0;

    warningCount = 0;

    criticalCount = 0;

    Logger::info(
        "Camera Diagnostic Monitor Initialized"
    );
}

SensorStatus DeviceMonitor::classify(
    const SensorReading& reading)
{
    if (!std::isfinite(reading.value) ||
        reading.warningLimit > reading.criticalLimit)
    {
        return SensorStatus::INVALID;
    }

    if (reading.value >= reading.criticalLimit)
    {
        return SensorStatus::CRITICAL;
    }

    if (reading.value >= reading.warningLimit)
    {
        return SensorStatus::WARNING;
    }

    return SensorStatus::NORMAL;
}

SensorStatus DeviceMonitor::evaluate(
    const SensorReading& reading)
{
    return classify(reading);
}

void DeviceMonitor::processReading(
    const SensorReading& reading)
{
    totalReadings++;

    SensorStatus status = evaluate(reading);

    switch (status)
    {
        case SensorStatus::NORMAL:

            Logger::info(
                reading.sensorName +
                " : Operating Normally"
            );

            break;

        case SensorStatus::WARNING:

            warningCount++;

            Logger::warning(
                reading.sensorName +
                " : Temperature/Value Warning"
            );

            break;

        case SensorStatus::CRITICAL:

            criticalCount++;

            Logger::error(
                reading.sensorName +
                " : Critical Fault Detected"
            );

            break;

        case SensorStatus::INVALID:

            Logger::error(
                reading.sensorName +
                " : Invalid Sensor Reading"
            );

            break;
    }
}
