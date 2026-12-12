
#pragma once

#include <string>

enum class SensorStatus
{
    NORMAL,
    WARNING,
    CRITICAL,
    INVALID
};

struct SensorReading
{
    std::string sensorName;

    double value;

    double warningLimit;

    double criticalLimit;
};

class DeviceMonitor
{
public:

    DeviceMonitor();

    SensorStatus evaluate(
        const SensorReading& reading
    );

    void processReading(
        const SensorReading& reading
    );

private:

    int totalReadings;

    int warningCount;

    int criticalCount;

    SensorStatus classify(
        const SensorReading& reading
    );
};
