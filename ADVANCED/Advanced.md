1. Advanced Object-Oriented Programming

  1. Multiple inheritance
    * Multiple inheritance means one derived class inherits from two or more base classes.

  2. Virtual inheritance
    * Virtual inheritance is used to prevent duplicate copies of a common base class in a diamond inheritance structure.

  3. Runtime polymorphism
    * Runtime polymorphism means the function that executes is determined at runtime based on the actual object type.
    It is achieved using:
      - Inheritance
      - Virtual functions
      - Base class pointers or references

  5. Compile-time polymorphism
    * Compile-time polymorphism means the compiler determines which function or implementation to use during compilation.
    It is commonly achieved through:
      - Function overloading
      - Operator overloading
      - Templates

  6. Function overriding 
    * A derived class provides its own implementation of a virtual function declared in the base class.

  7. Function hiding
    * A derived class declares a function with the same name as a base-class function. This can hide the base-class overloads, even if their parameter lists differ.

  8. Object slicing
  1 Virtual destructors
  1 Pure virtual functions
  1 CRTP (Curiously Recurring Template Pattern)
  1 Pimpl idiom
  1 Dependency injection
  1 Composition vs inheritance
  1 Design by contract

2. Advanced Memory Management
- Stack and heap internals
- Dynamic memory allocation
- Object padding and layout
- Placement new
- Custom memory allocators
- Memory pools
- RAII
- Smart pointers (unique_ptr, shared_ptr, weak_ptr)
- Custom deleters
- Move semantics
- Copy elision
- Perfect forwarding
- Memory leaks and dangling references
- Cache locality
- False sharing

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