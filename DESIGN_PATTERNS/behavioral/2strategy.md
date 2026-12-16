# Strategy Pattern

Strategy Pattern defines a family of algorithms, encapsulates each algorithm separately, and makes them interchangeable.

#### Real-world example: Payment Methods

Imagine an online shopping application.

**You can pay using:**
- Credit Card
- UPI
- PayPal

The payment method can be selected at runtime.

### Code

```cpp
#include <iostream>
using namespace std;

// Strategy interface
class Payment
{
    public:
        virtual void pay(int amount) = 0;
        virtual ~Payment() {}
};

// Strategy 1
class CreditCard : public Payment
{
    public:
        void pay(int amount) override
        {
            cout << "Paid " << amount
                 << " using Credit Card" << endl;
        }
};

// Strategy 2
class UPI : public Payment
{
    public:
        void pay(int amount) override
        {
            cout << "Paid " << amount
                 << " using UPI" << endl;
        }
};

// Context
class ShoppingCart
{
    private:
        Payment* payment;

    public:
        ShoppingCart(Payment* p)
        {
            payment = p;
        }

        void checkout(int amount)
        {
            payment->pay(amount);
        }
};

int main()
{
    CreditCard card;
    UPI upi;

    ShoppingCart cart1(&card);
    ShoppingCart cart2(&upi);

    cart1.checkout(1000);
    cart2.checkout(2000);

    return 0;
}
```

### Output

```text
Paid 1000 using Credit Card
Paid 2000 using UPI
```

### How does it work?

1. Define a common Strategy interface.
2. Implement different algorithms.
3. Context stores a reference to a selected strategy.
4. Client selects the required strategy.
5. Context executes the selected algorithm.

### When to use:

- Payment methods.
- Sorting algorithms.
- Compression algorithms.
- Authentication methods.
- Different routing algorithms.

> Remember: Strategy = Select an algorithm without changing the client code.
