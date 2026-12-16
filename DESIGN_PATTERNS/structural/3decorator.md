# Decorator Pattern

Decorator Pattern allows you to add additional functionality to an existing object without modifying its original class.

Real-world example: Pizza Toppings

Imagine you order a basic pizza.

You can add extra features:
- Cheese
- Mushroom
- Olives

Each topping adds additional functionality and cost to the original pizza.

### Code

```cpp
#include <iostream>
using namespace std;

// Common interface
class Pizza
{
    public:
        virtual string getDescription() = 0;
        virtual int getCost() = 0;

        virtual ~Pizza() {}
};

// Basic pizza
class BasicPizza : public Pizza
{
    public:
        string getDescription() override
        {
            return "Basic Pizza";
        }

        int getCost() override
        {
            return 100;
        }
};

// Base Decorator
class PizzaDecorator : public Pizza
{
    protected:
        Pizza* pizza;

    public:
        PizzaDecorator(Pizza* p)
        {
            pizza = p;
        }
};

// Cheese Decorator
class Cheese : public PizzaDecorator
{
    public:
        Cheese(Pizza* p) : PizzaDecorator(p) {}

        string getDescription() override
        {
            return pizza->getDescription() + " + Cheese";
        }

        int getCost() override
        {
            return pizza->getCost() + 30;
        }
};

// Mushroom Decorator
class Mushroom : public PizzaDecorator
{
    public:
        Mushroom(Pizza* p) : PizzaDecorator(p) {}

        string getDescription() override
        {
            return pizza->getDescription() + " + Mushroom";
        }

        int getCost() override
        {
            return pizza->getCost() + 20;
        }
};

int main()
{
    Pizza* pizza = new BasicPizza();

    pizza = new Cheese(pizza);

    pizza = new Mushroom(pizza);

    cout << pizza->getDescription() << endl;
    cout << "Total Cost: " << pizza->getCost() << endl;

    // Note: ownership cleanup is omitted in this basic example.
    return 0;
}
```

### Output

```text
Basic Pizza + Cheese + Mushroom
Total Cost: 150
```

### How does it work?

1. Create a basic object.
2. Wrap it with a decorator.
3. Decorator adds additional functionality.
4. You can wrap the object with more decorators.
5. Each decorator preserves the common interface.

### When to use:

- Adding logging.
- Adding encryption.
- Adding compression.
- Adding optional features.
- Extending functionality without modifying original classes.

> Remember: Decorator = Add functionality to an object.
