# Builder Pattern

Builder Pattern constructs a complex object step by step, separating the construction process from the final object.

#### Real-world example: Computer Configuration

Imagine you want to build a computer.

You need to configure:
- Processor
- RAM
- Storage
- Graphics Card

Instead of passing all these parameters through one large constructor, Builder allows you to configure them individually.

### Code 

```cpp
#include <iostream>
using namespace std;

class Computer
{
    public:

        string processor;
        int ram;
        int storage;
        string graphicsCard;

        void display()
        {
            cout << "Processor: " << processor << endl;
            cout << "RAM: " << ram << " GB" << endl;
            cout << "Storage: " << storage << " GB" << endl;
            cout << "Graphics: " << graphicsCard << endl;
        }
};

class ComputerBuilder
{
    private:

        Computer computer;

    public:

        ComputerBuilder& setProcessor(string p)
        {
            computer.processor = p;
            return *this;
        }

        ComputerBuilder& setRAM(int r)
        {
            computer.ram = r;
            return *this;
        }

        ComputerBuilder& setStorage(int s)
        {
            computer.storage = s;
            return *this;
        }

        ComputerBuilder& setGraphicsCard(string g)
        {
            computer.graphicsCard = g;
            return *this;
        }

        Computer build()
        {
            return computer;
        }
};

int main()
{
    Computer pc = ComputerBuilder()
                  .setProcessor("Intel i7")
                  .setRAM(16)
                  .setStorage(512)
                  .setGraphicsCard("NVIDIA RTX")
                  .build();

    pc.display();

    return 0;
}
```

### Output 

```text
Processor: Intel i7
RAM: 16 GB
Storage: 512 GB
Graphics: NVIDIA RTX
```

#### How does it work?

1. Create the final object class.
2. Create a Builder class.
3. Add individual methods for setting properties.
4. Return the Builder reference from each method to support method chaining.
5. Call build() to obtain the completed object.

#### When to use:

- Computer configuration.
- Complex user registration objects.
- HTTP request construction.
- Configuration objects.
- Objects with many optional parameters.
