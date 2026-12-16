# Facade Pattern

Facade Pattern provides a simplified interface to a complex subsystem.

Instead of interacting with multiple subsystem classes directly, the client communicates through one Facade class.

#### Real-world example: Car Dashboard

Imagine starting a car.

Several internal systems work together:
- Engine
- Fuel System
- Ignition System

You simply turn the key or press the start button.

You don't manually operate every internal system.

### Code 

```cpp
#include <iostream>
using namespace std;

// Subsystem 1
class Engine
{
    public:
        void start()
        {
            cout << "Engine Started" << endl;
        }
};

// Subsystem 2
class FuelSystem
{
    public:
        void supplyFuel()
        {
            cout << "Fuel Supplied" << endl;
        }
};

// Subsystem 3
class IgnitionSystem
{
    public:
        void activate()
        {
            cout << "Ignition Activated" << endl;
        }
};

// Facade
class CarFacade
{
    private:
        Engine engine;
        FuelSystem fuel;
        IgnitionSystem ignition;
    
    public:
        void startCar()
        {
            fuel.supplyFuel();
            ignition.activate();
            engine.start();
        }
};

int main()
{
    CarFacade car;

    car.startCar();

    return 0;
}
```

### Output

```text
Fuel Supplied
Ignition Activated
Engine Started
```

### How does it work?

1. Create separate subsystem classes.
2. Create a Facade class.
3. Facade internally manages the subsystem objects.
4. Client calls one simple method.
5. Facade coordinates all the required operations.

### When to use:

- Complex libraries.
- Large subsystems.
- Simplifying API usage.
- Application startup sequences.
- Wrapping third-party systems.

> Remember: Facade = Simplify access to a complex system.


