# SOLID Principles: Interface Segregation Principle (ISP)

> [!NOTE]
> **Core Rule:** A class should not be forced to implement methods that it does not need.

Instead of creating one large interface, create smaller, focused interfaces for specific functionalities.

---

## ❌ Problem: Violating ISP

Imagine a single `ICamera` interface that forces every camera type to implement starting, capturing, and resetting:

```cpp
#include <iostream>
using namespace std;

class ICamera {
    public:
        virtual void startCamera() = 0;
        virtual void captureImage() = 0;
        virtual void resetCamera() = 0;

        virtual ~ICamera() = default;
};

class VirtualCamera : public ICamera {
    public:
        void startCamera() override {
            cout << "Virtual Camera started\n";
        }
        void captureImage() override {
            // Not supported
        }
        void resetCamera() override {
            // Not supported
        }
};
```

### Why is this bad?

The `VirtualCamera` class is forced to implement methods that it does not support.

1. `startCamera()` is required.
2. `captureImage()` is not supported.
3. `resetCamera()` is not supported.
4. The class may contain empty methods or unnecessary implementations.

This makes the interface unnecessarily large and difficult to maintain.

---

## ✅ Solution: Following ISP

Split the large interface into smaller interfaces based on individual capabilities.

```cpp
#include <iostream>
using namespace std;

// Interface for starting a camera
class IStartable {
    public:
        virtual void startCamera() = 0;
        virtual ~IStartable() = default;
};

// Interface for capturing images
class ICapturable {
    public:
        virtual void captureImage() = 0;
        virtual ~ICapturable() = default;
};

// Interface for resetting a camera
class IResettable {
    public:
        virtual void resetCamera() = 0;
        virtual ~IResettable() = default;
};

// Physical Front Camera
class FrontCamera : public IStartable,
                    public ICapturable,
                    public IResettable {
    public:
        void startCamera() override {
            cout << "Front Camera started\n";
        }

        void captureImage() override {
            cout << "Front Camera capturing image\n";
        }

        void resetCamera() override {
            cout << "Front Camera reset\n";
        }
};

// Virtual Camera
class VirtualCamera : public IStartable {
    public:
        void startCamera() override {
            cout << "Virtual Camera started\n";
        }
};
```

### Why is this better?

1. Each interface represents one specific capability.
2. `FrontCamera` implements the capabilities it supports.
3. `VirtualCamera` implements only the starting capability.
4. Classes are not forced to implement unnecessary methods.
5. New capabilities can be introduced through separate interfaces.

---

## 📊 Summary Breakdown

| Interface | Responsibility | Implemented By |
|---|---|---|
| **`IStartable`** | Camera starting | FrontCamera, VirtualCamera |
| **`ICapturable`** | Image capturing | FrontCamera |
| **`IResettable`** | Camera resetting | FrontCamera |

> [!TIP]
> **Takeaway:** Prefer multiple small, focused interfaces instead of one large interface that forces classes to implement unnecessary methods.