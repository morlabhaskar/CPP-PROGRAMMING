# Singleton Pattern

Singleton ensures that a class has only one instance and provides a global access point to that instance.

#### Real-world example: Database Connection Manager

Imagine an application where multiple modules need to access the same database manager.

Instead of creating multiple database manager objects, we create only one shared instance.

### Code

```cpp
#include <iostream>
using namespace std;

class Database
{
    private:
        // Private constructor
        Database()
        {
            cout << "Database Object Created" << endl;
        }

    public:
        // Prevent copying
        Database(const Database&) = delete;
        Database& operator=(const Database&) = delete;

        // Single instance
        static Database& getInstance()
        {
            static Database instance;
            return instance;
        }
        void connect()
        {
            cout << "Database Connected" << endl;
        }
};

int main()
{
    Database& db1 = Database::getInstance();
    Database& db2 = Database::getInstance();

    db1.connect();

    cout << &db1 << endl;
    cout << &db2 << endl;

    return 0;
}
```
### Output

```text
Database Object Created
Database Connected
0x64b82d7ee151
0x64b82d7ee151
```

### How does it work?

1. Private constructor prevents external object creation.
2. Static local variable maintains a single instance.
3. getInstance() provides access to the instance.
4. Deleted copy operations prevent copying the object.

### When to use:

- Database Manager
- Logger
- Configuration Manager
- Cache Manager





















