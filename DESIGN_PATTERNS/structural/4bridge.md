# Bridge Pattern

Bridge Pattern separates abstraction from implementation so that both can evolve independently.

Real-world example: Remote Control and Devices

Imagine you have different remote controls and different electronic devices.

**Remote controls:**
- Basic Remote
- Advanced Remote

**Devices:**
- TV
- Radio

You should be able to combine different remotes with different devices without creating a separate class for every combination.

### Code

```cpp
#include <iostream>
using namespace std;

// Implementation interface
class Device
{
    public:
        virtual void turnOn() = 0;
        virtual ~Device() {}
};

// Concrete implementation 1
class TV : public Device
{
    public:
        void turnOn() override
        {
            cout << "TV Turned ON" << endl;
        }
};

// Concrete implementation 2
class Radio : public Device
{
    public:
        void turnOn() override
        {
            cout << "Radio Turned ON" << endl;
        }
};

// Abstraction
class Remote
{
    protected:
        Device* device;

    public:
        Remote(Device* d)
        {
            device = d;
        }

        virtual void pressPower()
        {
            device->turnOn();
        }

        virtual ~Remote() {}
};

int main()
{
    TV tv;
    Radio radio;

    Remote remote1(&tv);
    Remote remote2(&radio);

    remote1.pressPower();
    remote2.pressPower();

    return 0;
}
```

### Output

```text
TV Turned ON
Radio Turned ON
```

### How does it work?

1. Device defines the implementation interface.
2. TV and Radio implement the device interface.
3. Remote holds a reference to a Device.
4. Remote delegates its operation to the selected device.
5. Different remotes can work with different devices.

### When to use:

- Multiple platforms and implementations.
- Cross-platform applications.
- Different hardware backends.
- Separating UI from underlying services.

> Remember: Bridge = Separate abstraction from implementation.









