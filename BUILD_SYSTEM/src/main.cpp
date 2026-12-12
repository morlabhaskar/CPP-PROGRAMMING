
#include "device_monitor.h"
#include "logger.h"

#include <vector>

int main()
{
    Logger::info("Starting Camera Manager Simulation");

    DeviceMonitor monitor;

    std::vector<SensorReading> readings =
    {
        {"Front Camera Temperature", 45.0, 60.0, 80.0},

        {"Rear Camera Temperature", 65.0, 60.0, 80.0},

        {"Serializer Temperature", 85.0, 60.0, 80.0},

        {"Deserializer Temperature", 35.0, 60.0, 80.0},

        {"Camera Power Supply", 95.0, 90.0, 110.0}
    };

    for (const auto& reading : readings)
    {
        monitor.processReading(reading);
    }

    Logger::info("Camera Diagnostic Monitoring Completed");

    return 0;
}
