# SOLID Principles: Dependency Inversion Principle (DIP)

> [!NOTE]
> **Core Rule:** High-level modules should not depend directly on low-level modules. Both should depend on abstractions.

This means important business logic should depend on interfaces or abstract classes instead of directly depending on concrete implementations.

---

## ❌ Problem: Violating DIP

Imagine a `CameraManager` that directly creates and depends on a concrete hardware driver:

```cpp
#include <iostream>
using namespace std;

// Low-level module
class CameraDriver {
    public:
        void initialize() {
            cout << "Camera hardware initialized\n";
        }
};

// High-level module
class CameraManager {
    private:
        CameraDriver driver;

    public:
        void startCamera() {
            driver.initialize();
            cout << "Camera Manager started\n";
        }
};

int main() {
    CameraManager manager;
    manager.startCamera();

    return 0;
}
```

### Why is this bad?

The `CameraManager` directly depends on the concrete `CameraDriver` class.

1. The manager is tightly coupled to one hardware driver.
2. Replacing the hardware driver requires modifying `CameraManager`.
3. Testing with a mock or virtual driver becomes difficult.
4. Reusing the manager with different camera implementations becomes harder.

---

## ✅ Solution: Following DIP

Introduce an abstract interface. Both the high-level manager and low-level drivers depend on that abstraction.

```cpp
#include <iostream>
using namespace std;

// Abstraction
class ICameraDriver {
    public:
        virtual void initialize() = 0;
        virtual ~ICameraDriver() = default;
};

// Low-level hardware driver
class HardwareCameraDriver : public ICameraDriver {
    public:
        void initialize() override {
            cout << "Hardware Camera initialized\n";
        }
};

// Another implementation
class VirtualCameraDriver : public ICameraDriver {
    public:
        void initialize() override {
            cout << "Virtual Camera initialized\n";
        }
};

// High-level module
class CameraManager {
    private:
        ICameraDriver& driver;
    
    public:
        // Dependency Injection through constructor
        CameraManager(ICameraDriver& cameraDriver)
            : driver(cameraDriver) {
        }
    
        void startCamera() {
            driver.initialize();
            cout << "Camera Manager started\n";
        }
};

int main() {
    HardwareCameraDriver hardwareDriver;
    VirtualCameraDriver virtualDriver;

    CameraManager manager1(hardwareDriver);
    CameraManager manager2(virtualDriver);

    manager1.startCamera();
    manager2.startCamera();

    return 0;
}
```

### Why is this better?

1. `CameraManager` depends on the `ICameraDriver` abstraction.
2. `HardwareCameraDriver` and `VirtualCameraDriver` implement the same interface.
3. Different driver implementations can be supplied without modifying `CameraManager`.
4. Testing becomes easier because a mock driver can be injected.
5. Constructor injection provides the required dependency from outside the class.

---

## 📊 Summary Breakdown

| Class Name | Responsibility | DIP Benefit |
|---|---|---|
| **`ICameraDriver`** | Defines the common driver interface | Provides an abstraction |
| **`HardwareCameraDriver`** | Initializes physical camera hardware | Concrete hardware implementation |
| **`VirtualCameraDriver`** | Initializes a virtual camera | Alternative implementation |
| **`CameraManager`** | Controls camera initialization | Depends on abstraction instead of a concrete driver |

> [!TIP]
> **Takeaway:** Depend on abstractions rather than concrete classes. Use dependency injection to provide the required implementation.