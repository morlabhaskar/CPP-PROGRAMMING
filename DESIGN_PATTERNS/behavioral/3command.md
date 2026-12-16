# Command Pattern

Command Pattern converts a request or operation into a separate object.

This allows requests to be stored, queued, executed, logged, or undone independently.

#### Real-world example: Remote Control

Imagine a television remote.

**Each button represents a command:**
- Power ON
- Power OFF
- Volume UP
- Volume DOWN

The remote doesn't need to know the internal implementation of each operation.

### Code

```cpp
#include <iostream>
using namespace std;

// Receiver
class Light
{
    public:
        void turnOn()
        {
            cout << "Light Turned ON" << endl;
        }
    
        void turnOff()
        {
            cout << "Light Turned OFF" << endl;
        }
};

// Command interface
class Command
{
    public:
        virtual void execute() = 0;
        virtual ~Command() {}
};

// Concrete Command
class TurnOnCommand : public Command
{
    private:
        Light* light;

    public:
        TurnOnCommand(Light* l) : light(l) {}

        void execute() override
        {
            light->turnOn();
        }
};

// Concrete Command
class TurnOffCommand : public Command
{
    private:
        Light* light;

    public:
        TurnOffCommand(Light* l) : light(l) {}

        void execute() override
        {
            light->turnOff();
        }
};

// Invoker
class Remote
{
    private:
        Command* command;

    public:
        void setCommand(Command* c)
        {
            command = c;
        }

        void pressButton()
        {
            command->execute();
        }
};

int main()
{
    Light light;

    TurnOnCommand on(&light);
    TurnOffCommand off(&light);

    Remote remote;

    remote.setCommand(&on);
    remote.pressButton();

    remote.setCommand(&off);
    remote.pressButton();

    return 0;
}
```

### Output

```text
Light Turned ON
Light Turned OFF
```

### How does it work?

1. Create a Command interface.
2. Implement separate command classes.
3. Each command stores the receiver object.
4. Invoker executes the command without knowing its internal implementation.
5. Different commands can be assigned dynamically.

### When to use:

- Undo and redo operations.
- GUI buttons.
- Task queues.
- Transaction processing.
- Remote controls.

> Remember: Command = Convert an operation into an object.

