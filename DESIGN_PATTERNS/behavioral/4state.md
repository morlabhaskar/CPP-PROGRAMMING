# State Pattern

State Pattern allows an object to change its behavior when its internal state changes.

The object appears to change its class because different states provide different behavior.

#### Real-world example: Traffic Signal

A traffic signal has three states:
- Red
- Yellow
- Green

Its behavior changes depending on the current state.

### Code

```cpp
#include <iostream>
using namespace std;

// State interface
class TrafficState
{
    public:
        virtual void display() = 0;
        virtual ~TrafficState() {}
};

// Red State
class RedState : public TrafficState
{
    public:
        void display() override
        {
            cout << "RED: Stop" << endl;
        }
};

// Yellow State
class YellowState : public TrafficState
{
    public:
        void display() override
        {
            cout << "YELLOW: Get Ready" << endl;
        }
};

// Green State
class GreenState : public TrafficState
{
    public:
        void display() override
        {
            cout << "GREEN: Go" << endl;
        }
};

// Context
class TrafficLight
{
    private:
        TrafficState* state;

    public:
        TrafficLight(TrafficState* s)
        {
            state = s;
        }

        void setState(TrafficState* s)
        {
            state = s;
        }

        void show()
        {
            state->display();
        }
};

int main()
{
    RedState red;
    YellowState yellow;
    GreenState green;

    TrafficLight signal(&red);

    signal.show();

    signal.setState(&yellow);
    signal.show();

    signal.setState(&green);
    signal.show();

    return 0;
}
```

### Output

```text
RED: Stop
YELLOW: Get Ready
GREEN: Go
```

### How does it work?

1. Define a common State interface.
2. Create separate state classes.
3. Context maintains the current state.
4. Changing the state changes the object's behavior.
5. Context delegates operations to the active state.

### When to use:

- Traffic signals.
- Vending machines.
- Order processing.
- Network connection states.
- Media players.

> Remember: State = Change behavior based on the current state.


