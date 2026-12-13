# 1. Advanced Object-Oriented Programming in C++

## 1.1 Multiple Inheritance
> - Multiple inheritance means one derived class inherits from two or more base classes.

---

## 1.2 Virtual Inheritance
> - Virtual inheritance is used to prevent duplicate copies of a common base class in a diamond inheritance structure.

---

## 1.3 Runtime Polymorphism
> - Runtime polymorphism means the function that executes is determined at runtime based on the actual object type.
- It is achieved using:
  - Inheritance
  - Virtual functions
  - Base-class pointers or references

---

## 1.4 Compile-Time Polymorphism
> - Compile-time polymorphism means the compiler determines which function or implementation to use during compilation.
- It is commonly achieved through:
  - Function overloading
  - Operator overloading
  - Templates

---

## 1.5 Function Overriding
> - A derived class provides its own implementation of a virtual function declared in the base class.

---

## 1.6 Function Hiding
> - A derived class declares a function with the same name as a base-class function. This can hide the base-class overloads, even if their parameter lists differ.

---

## 1.7 Object Slicing
> - Object slicing occurs when a derived-class object is copied into a base-class object by value. The derived-class-specific portion is lost.

---

## 1.8 Virtual Destructors
> - A virtual destructor ensures that when you delete a derived-class object through a base-class pointer, both the derived and base destructors execute correctly.

---

## 1.9 Pure Virtual Functions
> - A pure virtual function is a virtual function declared with `= 0`. It forces concrete derived classes to provide an implementation.

---

## 1.10 CRTP (Curiously Recurring Template Pattern)
- CRTP is a C++ technique where a derived class passes itself as a template argument to its base class.
- It provides compile-time polymorphism without traditional virtual function dispatch.

### 💻 Example
```cpp
#include <iostream>
using namespace std;

template <typename Derived>
class Camera
{
  public:
      void start()
      {
          static_cast<Derived*>(this)->startImpl();
      }
};

class FrontCamera : public Camera<FrontCamera>
{
  public:
      void startImpl()
      {
          cout << "Front camera started\n";
      }
};

int main()
{
    FrontCamera cam;
    cam.start();
}
```

---

## 1.11 Pimpl Idiom
- **Pimpl** = Pointer to Implementation.
- **Definition:** Pimpl hides the internal implementation of a class behind a pointer, keeping implementation details out of the public header.
- It is useful for reducing compile-time dependencies and protecting implementation details.

---

## 1.12 Dependency Injection (DI)
- Dependency Injection means providing the dependencies a class needs from outside instead of creating those dependencies internally.

### ❌ Without Dependency Injection
```cpp
class Camera
{
  public:
      void start()
      {
          cout << "Camera started\n";
      }
};

class CameraManager
{
  private:
      Camera camera;

  public:
      void initialize()
      {
          camera.start();
      }
};
```

### ✅ With Dependency Injection
```cpp
class ICamera
{
  public:
      virtual void start() = 0;
      virtual ~ICamera() = default;
};

class FrontCamera : public ICamera
{
  public:
      void start() override
      {
          cout << "Front camera started\n";
      }
};

class CameraManager
{
  private:
      ICamera& camera;

  public:
      CameraManager(ICamera& cam) : camera(cam) {}

      void initialize()
      {
          camera.start();
      }
};
```

### 🚀 Usage
```cpp
FrontCamera front;
CameraManager manager(front);
manager.initialize();
```
> - The camera dependency is injected through the constructor.

---

## 1.13 Composition vs Inheritance
> - Both are ways of reusing functionality, but they represent different relationships.

### i. Inheritance — IS-A Relationship
- A derived class is a specialized type of its base class.

### ii. Composition — HAS-A Relationship
- One class contains another class as a member.

| Inheritance | Composition |
| :--- | :--- |
| **IS-A relationship** | **HAS-A relationship** |
| Uses base and derived classes | Uses member objects |
| Extends existing behavior | Combines independent functionality |
| Can increase coupling | Often provides more flexibility |

---

## 1.14 Design by Contract
- Design by Contract means defining clear conditions that must be satisfied before and after a function executes, along with conditions that must remain true for an object.
- It has three main parts:
  1. **Preconditions** — What must be true before execution?
  2. **Postconditions** — What must be true after execution?
  3. **Invariants** — What must always remain true?

### 💻 Example
```cpp
#include <cassert>
#include <iostream>
using namespace std;

class Camera
{
  private:
      bool initialized = false;

  public:
      void initialize()
      {
          initialized = true;
      }

      void capture()
      {
          // Precondition
          assert(initialized == true);

          cout << "Capturing image\n";

          // Postcondition could verify capture success
      }
};
```

---

## 1.15 Perfect Forwarding
> - Perfect Forwarding allows a function to pass arguments to another function while preserving their original value category (lvalue or rvalue) and const properties.
> - It uses template forwarding references (`T&&`) and `std::forward<T>()`.

### 💻 Example
```cpp
#include <iostream>
#include <utility>
using namespace std;

void process(int& x) {
    cout << "Lvalue argument\n";
}

void process(int&& x) {
    cout << "Rvalue argument\n";
}

template <typename T>
void wrapper(T&& arg) {
    process(forward<T>(arg));
}

int main() {
    int a = 10;

    wrapper(a);   // Lvalue argument
    wrapper(20);  // Rvalue argument

    return 0;
}
```

### 🔍 How Does It Work?
1. `wrapper(a)` receives an lvalue, so `T` becomes `int&`.
2. `wrapper(20)` receives an rvalue, so `T` becomes `int`.
3. `T&&` acts as a forwarding reference in this template context.
4. `std::forward<T>(arg)` preserves the original argument category when calling `process()`.



3. Advanced C++11/14/17/20 Features
- auto and decltype
- Lambda expressions
- Variadic templates
- Fold expressions
- Template specialization
- SFINAE
- Concepts and constraints (C++20)
- constexpr and consteval
- if constexpr
- Structured bindings
- std::optional
- std::variant
- std::any
- std::string_view
- std::span
- std::filesystem
- std::invoke
- std::function
- std::bind
- Ranges and views
- Coroutines

4. Advanced Multithreading and Concurrency
- Thread lifecycle
- Thread synchronization
- Mutex and recursive mutex
- std::lock_guard
- std::unique_lock
- std::shared_mutex
- Condition variables
- Semaphores
- Atomic operations
- Compare-and-swap (CAS)
- Lock-free programming
- Wait-free programming
- Deadlocks
- Race conditions
- Priority inversion
- Thread-safe singleton
- Producer-consumer pattern
- Thread pools
- Futures and promises
- std::async
- Memory ordering
- Barriers and latches

5. Advanced STL and Data Structures
- Vector internals
- Deque internals
- List internals
- Map and unordered_map internals
- Set and unordered_set internals
- Priority queues
- Iterators and iterator invalidation
- Custom comparators
- Custom allocators
- STL algorithm complexity
- Custom containers
- Intrusive containers
- Circular buffers
- Ring buffers

6. Advanced Exception and Error Handling
- Exception handling internals
- Exception safety guarantees
  - No-throw guarantee
  - Strong guarantee
  - Basic guarantee
- Custom exception classes
- noexcept
- Exception propagation
- Error codes vs exceptions
- std::error_code
- std::error_condition
- std::expected (C++23)
- Fail-safe error handling
- Error recovery mechanisms

7. Advanced Templates and Generic Programming
- Function templates
- Class templates
- Template specialization
- Partial specialization
- Variadic templates
- Template metaprogramming
- Type traits
- std::enable_if
- SFINAE
- Concepts
- CRTP
- Policy-based design
- Compile-time computation
- Type deduction
- Perfect forwarding
- Universal references

8. Design Patterns Used in Real Projects
- Singleton pattern
- Factory pattern
- Abstract factory pattern
- Builder pattern
- Observer pattern
- Strategy pattern
- Adapter pattern
- Proxy pattern
- Decorator pattern
- Command pattern
- State pattern
- Dependency injection
- Publisher-subscriber pattern
- Producer-consumer pattern
- Reactor pattern
Practical example: A Camera Manager can use the Command pattern to process camera start, stop, reset, and configuration commands.

9. Advanced File Handling and I/O
- File streams internals
- Binary file handling
- File descriptors
- Buffered and unbuffered I/O
- Memory-mapped files
- Asynchronous I/O
- POSIX file operations
- read(), write(), open(), close()
- I/O error handling
- Serial communication interfaces
- Device communication through file descriptors
10. Advanced System-Level C++

- Process creation and termination
- Thread scheduling
- CPU affinity
- Thread priority
- Inter-process communication (IPC)
- Shared memory
- Message queues
- Pipes and named pipes
- Signals
- POSIX APIs
- System calls
- Socket programming
- Endianness
- Bit manipulation
- Register-level operations
- Hardware abstraction layers (HAL)

11. Advanced Performance Optimization
- CPU cache architecture
- Cache locality
- Cache alignment
- False sharing
- Branch prediction
- Branchless programming
- Compiler optimization
- Function inlining
- Move optimization
- Copy reduction
- Zero-copy techniques
- Memory bandwidth
- Algorithm complexity
- Profiling
- Execution-time optimization
- Compile-time vs runtime computation

12. Real-Time C++ Programming
Important for automotive embedded systems
- Hard real-time vs soft real-time
- Deterministic execution
- Worst-case execution time (WCET)
- Deadline management
- Real-time thread scheduling
- Priority-based scheduling
- Priority inversion
- Priority inheritance
- Bounded memory allocation
- Avoiding dynamic allocation in critical paths
- Avoiding unpredictable blocking
- Real-time synchronization
- Interrupt-safe programming
- Thread-safe programming
- Watchdog integration
- Timeout handling
- Deadline monitoring
- Jitter analysis
- Real-time resource management

13. Advanced Debugging and Troubleshooting
- GDB debugging
- Core dump analysis
- Stack trace analysis
- Memory leak detection
- AddressSanitizer (ASan)
- ThreadSanitizer (TSan)
- UndefinedBehaviorSanitizer (UBSan)
- Valgrind
- Race condition debugging
- Deadlock analysis
- Performance profiling
- Multithreaded debugging
- Symbol resolution
- Shared library loading
- Undefined symbols
- ABI compatibility
- Debugging optimized binaries

14. Modern C++ Architecture and Software Design
- Layered architecture
- Modular programming
- Component-based architecture
- Interface-based design
- Loose coupling
- High cohesion
- Dependency inversion
- Separation of concerns
- SOLID architecture
- Header and source file organization
- Static vs dynamic libraries
- Shared library design
- API and ABI design
- Version compatibility
- Cross-platform C++ development

15. Advanced Testing and Code Quality
- Unit testing
- Google Test
- Google Mock
- Integration testing
- System testing
- Mock objects
- Test fixtures
- Test-driven development (TDD)
- Code coverage
- Static code analysis
- MISRA C++
- AUTOSAR C++ guidelines
- Thread testing
- Stress testing
- Fault injection
- Regression testing

16. Advanced Build System and Compilation
- Preprocessor internals
- Header guards and #pragma once
- Translation units
- Compilation stages
- Linking stages
- Name mangling
- Static linking
- Dynamic linking
- Shared library loading
- CMake advanced features
- CMake targets and dependencies
- Cross-compilation
- Compiler flags
- Linker flags
- ABI and API compatibility
- Symbol visibility
- Runtime library dependencies

17. Embedded C++ and Hardware-Oriented Programming
- volatile and memory-mapped registers
- Bit fields and bit manipulation
- Register access abstraction
- Hardware abstraction layers
- Interrupt service routines (ISR)
- ISR-safe synchronization
- DMA and zero-copy buffers
- Endianness
- Hardware communication interfaces
- SPI, I2C, UART, CAN
- Error detection and recovery
- Watchdog management
- Resource-constrained programming
- Embedded C++ restrictions and best practices