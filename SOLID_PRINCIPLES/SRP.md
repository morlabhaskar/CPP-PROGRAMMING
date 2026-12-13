//S — Single Responsibility Principle (SRP)

A class should have only one responsibility, meaning it should have only one main reason to change.

#include <iostream>
using namespace std;

```
class Camera
{
public:
    void startCamera()
    {
        cout << "Camera started\n";
    }

    void stopCamera()
    {
        cout << "Camera stopped\n";
    }

    void writeLog()
    {
        cout << "Writing camera log\n";
    }

    void reportDTC()
    {
        cout << "Reporting DTC\n";
    }
};
```