# SOLID Principles: Liskov Substitution Principle (LSP)

> [!NOTE]
> **Core Rule:** Objects of a derived class should be usable wherever objects of the base class are expected, without breaking the correctness of the program.

This means a child class must correctly follow the behavior and contract defined by its parent class.

---

## ❌ Problem: Violating LSP

Imagine a base `Camera` class that defines a `startCamera()` function. A `VirtualCamera` inherits from it but cannot actually start a camera:

```cpp
#include <iostream>
#include <stdexcept>
using namespace std;

class Camera {
    public:
        virtual void startCamera() {
            cout << "Camera started\n";
        }
    
        virtual ~Camera() = default;
};

class FrontCamera : public Camera {
    public:
        void startCamera() override {
            cout << "Front Camera started\n";
        }
};

class VirtualCamera : public Camera {
    public:
        void startCamera() override {
            throw runtime_error("Virtual camera cannot start");
        }
};

void start(Camera& camera) {
    camera.startCamera();
}

int main() {
    FrontCamera front;
    VirtualCamera virtualCam;

    start(front);
    start(virtualCam);

    return 0;
}
```

### Why is this bad?

1. `FrontCamera` works correctly when passed to `start()`.
2. `VirtualCamera` throws an exception when passed to the same function.
3. The derived class does not preserve the expected behavior of the base class.
4. Code that works with `Camera` may fail when given a `VirtualCamera`.

This violates LSP.

---

## ✅ Solution: Following LSP

Separate the general camera abstraction from the ability to start a physical camera.

```cpp
#include <iostream>
using namespace std;

// Base class
class Camera {
    public:
        virtual void configure() {
            cout << "Camera configured\n";
        }

        virtual ~Camera() = default;
};

// Interface for cameras that support starting
class StartableCamera : public Camera {
    public:
        virtual void startCamera() = 0;
};

// Physical Front Camera
class FrontCamera : public StartableCamera {
    public:
        void configure() override {
            cout << "Front Camera configured\n";
        }

        void startCamera() override {
            cout << "Front Camera started\n";
        }
};

// Virtual Camera
class VirtualCamera : public Camera {
    public:
        void configure() override {
            cout << "Virtual Camera configured\n";
        }
};

void configureCamera(Camera& camera) {
    camera.configure();
}

void startCamera(StartableCamera& camera) {
    camera.startCamera();
}

int main() {
    FrontCamera front;
    VirtualCamera virtualCam;

    configureCamera(front);
    configureCamera(virtualCam);

    startCamera(front);

    return 0;
}
```

### Why is this better?

1. `FrontCamera` supports both configuration and starting.
2. `VirtualCamera` supports configuration without claiming to support physical camera starting.
3. Functions receive the correct abstraction for the operation they perform.
4. Derived classes preserve the expected behavior of their base classes.

---

## 📊 Summary Breakdown

| Class Name | Responsibility | LSP Benefit |
|---|---|---|
| **`Camera`** | Common camera configuration | Defines shared behavior |
| **`StartableCamera`** | Defines camera starting capability | Separates optional behavior |
| **`FrontCamera`** | Configures and starts the front camera | Correctly implements the starting contract |
| **`VirtualCamera`** | Configures the virtual camera | Does not inherit an unsupported operation |

> [!TIP]
> **Takeaway:** A derived class should be a valid replacement for its base class. Do not make child classes break the behavior expected from the parent.
