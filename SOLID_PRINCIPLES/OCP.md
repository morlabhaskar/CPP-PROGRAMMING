# SOLID Principles: Open/Closed Principle (OCP)

> [!NOTE]
> **Core Rule:** Software entities (classes, functions, modules) should be **open for extension but closed for modification**.

This means you should be able to add new functionality without modifying existing, tested code.

---

## ❌ Problem: Violating OCP

Imagine a `CameraManager` that uses `if-else` conditions to handle different camera types:

```cpp
#include <iostream>
using namespace std;

class CameraManager {
    public:
        void startCamera(int cameraType) {
            if (cameraType == 1) {
                cout << "Starting Front Camera\n";
            }
            else if (cameraType == 2) {
                cout << "Starting Rear Camera\n";
            }
        }
};

int main() {
    CameraManager manager;

    manager.startCamera(1);
    manager.startCamera(2);

    return 0;
}
```

### Why is this bad?

Suppose you want to introduce a new Surround Camera.

You must modify the existing `startCamera()` function and add another condition.

As the system grows, the number of conditions increases, making the code difficult to maintain and extend.

---

## ✅ Solution: Following OCP

Use an abstract class and inheritance to support new camera types without modifying the existing `CameraManager`.

```cpp
#include <iostream>
using namespace std;

// Abstract base class
class Camera {
    public:
        virtual void startCamera() = 0;
        virtual ~Camera() = default;
};

// Front Camera
class FrontCamera : public Camera {
    public:
        void startCamera() override {
            cout << "Starting Front Camera\n";
        }
};

// Rear Camera
class RearCamera : public Camera {
    public:
        void startCamera() override {
            cout << "Starting Rear Camera\n";
        }
};

// Surround Camera
class SurroundCamera : public Camera {
    public:
        void startCamera() override {
            cout << "Starting Surround Camera\n";
        }
};

// CameraManager depends on the abstraction
class CameraManager {
    public:
        void start(Camera& camera) {
            camera.startCamera();
        }
};

int main() {
    FrontCamera front;
    RearCamera rear;
    SurroundCamera surround;

    CameraManager manager;

    manager.start(front);
    manager.start(rear);
    manager.start(surround);

    return 0;
}
```

### Why is this better?

1. `CameraManager` works with the abstract `Camera` class.
2. Each camera type implements its own `startCamera()` function.
3. New camera types can be added without changing `CameraManager`.
4. Existing functionality remains unchanged.

---

## 📊 Summary Breakdown

| Class Name | Responsibility | OCP Benefit |
|---|---|---|
| **`Camera`** | Defines the common camera interface | Provides an extension point |
| **`FrontCamera`** | Starts the front camera | Adds front camera functionality |
| **`RearCamera`** | Starts the rear camera | Adds rear camera functionality |
| **`SurroundCamera`** | Starts the surround camera | Adds new functionality without modifying existing manager code |
| **`CameraManager`** | Starts a camera through the abstraction | Works with different camera types |

> [!TIP]
> **Takeaway:** Add new functionality by extending existing abstractions instead of repeatedly modifying existing classes.