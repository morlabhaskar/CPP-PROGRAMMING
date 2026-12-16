# Factory Pattern

Factory Pattern creates objects based on a given condition without exposing the object creation logic to the client.

#### Real-world example: Vehicle Factory

Imagine a vehicle manufacturing system that creates different types of vehicles.
- Car
- Bike
- Truck

### Code

```cpp
#include <iostream>
using namespace std;

// Common interface
class Vehicle
{
    public:
        virtual void drive() = 0;
        virtual ~Vehicle() {}
};
// Car
class Car : public Vehicle
{
    public:
        void drive() override
        {
            cout << "Driving a Car" << endl;
        }
};
// Bike
class Bike : public Vehicle
{
    public:
        void drive() override
        {
            cout << "Riding a Bike" << endl;
        }
};
// Truck
class Truck : public Vehicle
{
    public:
        void drive() override
        {
            cout << "Driving a Truck" << endl;
        }
};
// Factory
class VehicleFactory
{
    public:
        static Vehicle* createVehicle(string type)
        {
            if(type == "car")
                return new Car();

            else if(type == "bike")
                return new Bike();

            else if(type == "truck")
                return new Truck();

            return nullptr;
        }
};

int main()
{
    Vehicle* v1 = VehicleFactory::createVehicle("car");
    Vehicle* v2 = VehicleFactory::createVehicle("bike");

    if(v1)
        v1->drive();

    if(v2)
        v2->drive();

    delete v1;
    delete v2;

    return 0;
}
```

### Output

```text
Driving a Car
Riding a Bike
```

### How does it work?

1. Vehicle defines a common interface.
2. Car, Bike, and Truck implement that interface.
3. VehicleFactory decides which object to create.
4. The client doesn't need to know the internal creation logic.

#### When to use:

- Payment method creation.
- Notification object creation.
- Vehicle creation.
- Different file format handlers.

