# Adapter Pattern

Adapter Pattern allows two incompatible interfaces to work together by converting one interface into another interface expected by the client.

#### Real-world example: Power Plug Adapter

Imagine you have a device with a three-pin plug, but your electrical socket accepts a different plug type.

You use an adapter to make them compatible.

Suppose an application expects temperature in Celsius, but an existing temperature sensor provides Fahrenheit.

We use an Adapter to convert Fahrenheit into Celsius.

### Code

```cpp
#include <iostream>
using namespace std;

// Interface expected by application
class CelsiusSensor
{
    public:
        virtual double getTemperature() = 0;
        virtual ~CelsiusSensor() {}
};

// Existing sensor provides Fahrenheit
class FahrenheitSensor
{
    public:
        double getTemperatureFahrenheit()
        {
            return 98.6;
        }
};

// Adapter
class TemperatureAdapter : public CelsiusSensor
{
    private:
        FahrenheitSensor sensor;

    public:
        double getTemperature() override
        {
            double fahrenheit =
                sensor.getTemperatureFahrenheit();

            return (fahrenheit - 32) * 5.0 / 9.0;
        }
};

int main()
{
    CelsiusSensor* sensor = new TemperatureAdapter();

    cout << "Temperature: "
         << sensor->getTemperature()
         << " Celsius" << endl;

    delete sensor;

    return 0;
}
```

### Output 

```text
Temperature: 37 Celsius
```

### How does it work?

1. Application expects a CelsiusSensor.
2. Existing sensor provides Fahrenheit.
3. TemperatureAdapter connects the two interfaces.
4. Adapter converts Fahrenheit into Celsius.
5. Application uses the sensor without knowing the conversion details.

### When to use:

- Integrating third-party libraries.
- Connecting legacy systems.
- Converting incompatible APIs.
- Working with different communication interfaces.

> Remember: Adapter = Convert an interface.




