# SOLID Principles: Single Responsibility Principle (SRP)

> [!NOTE]
> **Core Rule:** A class should have only **one responsibility**, meaning it should have only **one main reason to change**.

---

## ❌ Problem: Violating SRP

Imagine a `Camera` class that handles camera control, logging, and diagnostic reporting all in one place:

```cpp
#include <iostream>
using namespace std;

class Camera {
    public:
        void startCamera() {
            cout << "Camera started\n";
        }

        void stopCamera() {
            cout << "Camera stopped\n";
        }

        void writeLog() {
            cout << "Writing camera log\n";
        }

        void reportDTC() {
            cout << "Reporting DTC\n";
        }
};
```

### Why is this bad?
The `Camera` class is overloaded with **three separate responsibilities**:
1. **Camera Operation** (`startCamera`, `stopCamera`)
2. **Logging** (`writeLog`)
3. **Diagnostic Reporting** (`reportDTC`)

If the logging format or diagnostic protocol changes, you are forced to modify the core `Camera` class.

---

## ✅ Solution: Following SRP

Separate each responsibility into its own dedicated class so every class has a single focus.

```mermaid
graph TD
    A[System Architecture] --> B[Camera: Hardware Control]
    A --> C[Logger: System Logs]
    A --> D[Diagnostics: DTC Reporting]
```

```cpp
#include <iostream>
using namespace std;

// 1. Handles only camera operations
class Camera {
    public:
        void startCamera() {
            cout << "Camera started\n";
        }

        void stopCamera() {
            cout << "Camera stopped\n";
        }
};

// 2. Handles only logging
class Logger {
    public:
        void writeLog() {
            cout << "Writing camera log\n";
        }
};

// 3. Handles only diagnostic reporting
class Diagnostics {
    public:
        void reportDTC() {
            cout << "Reporting DTC\n";
        }
};
```

---

## 📊 Summary Breakdown

| Class Name | Single Responsibility | Reason to Change |
| :--- | :--- | :--- |
| **`Camera`** | Camera operations | Hardware control logic changes |
| **`Logger`** | System logging | Log format or storage destination changes |
| **`Diagnostics`** | Diagnostic reporting | DTC error reporting rules change |

> [!TIP]
> **Takeaway:** Keep classes small and focused. One class should do one job well.