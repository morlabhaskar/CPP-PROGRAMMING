# Abstract Factory Pattern

Abstract Factory provides an interface for creating families of related objects without specifying their concrete classes.

#### Real-world example: Furniture Factory

Imagine a furniture application supporting two furniture styles:
- Modern Furniture
- Victorian Furniture

Each style has related products:
- Chair
- Sofa

### Code 

```cpp
#include <iostream>
using namespace std;

// Product 1
class Chair
{
    public:
        virtual void createChair() = 0;
        virtual ~Chair() {}
};

// Product 2
class Sofa
{
    public:
        virtual void createSofa() = 0;
        virtual ~Sofa() {}
};

// Modern Chair
class ModernChair : public Chair
{
    public:
        void createChair() override
        {
            cout << "Modern Chair Created" << endl;
        }
};

// Victorian Chair
class VictorianChair : public Chair
{
    public:
        void createChair() override
        {
            cout << "Victorian Chair Created" << endl;
        }
};

// Modern Sofa
class ModernSofa : public Sofa
{
    public:
        void createSofa() override
        {
            cout << "Modern Sofa Created" << endl;
        }
};

// Victorian Sofa
class VictorianSofa : public Sofa
{
    public:
        void createSofa() override
        {
            cout << "Victorian Sofa Created" << endl;
        }
};

// Abstract Factory
class FurnitureFactory
{
    public:
        virtual Chair* createChair() = 0;
        virtual Sofa* createSofa() = 0;

        virtual ~FurnitureFactory() {}
};

// Modern Factory
class ModernFactory : public FurnitureFactory
{
    public:
        Chair* createChair() override
        {
            return new ModernChair();
        }

        Sofa* createSofa() override
        {
            return new ModernSofa();
        }
};

// Victorian Factory
class VictorianFactory : public FurnitureFactory
{
    public:
        Chair* createChair() override
        {
            return new VictorianChair();
        }

        Sofa* createSofa() override
        {
            return new VictorianSofa();
        }
};

int main()
{
    FurnitureFactory* factory = new ModernFactory();

    Chair* chair = factory->createChair();
    Sofa* sofa = factory->createSofa();

    chair->createChair();
    sofa->createSofa();

    delete chair;
    delete sofa;
    delete factory;

    return 0;
}
```

### Output

```text
Modern Chair Created
Modern Sofa Created
```

#### How does it work?

1. Define product interfaces (Chair and Sofa).
2. Implement different product variations.
3. Define an abstract factory interface.
4. Implement separate factories for each furniture family.
5. Select a factory to create compatible products.

#### When to use:

- Different UI themes.
- Different operating system components.
- Different database families.
- Different furniture styles.

























































