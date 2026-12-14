# 🏗️ Software Design Patterns, Architecture & C++ Idioms

A comprehensive, structured reference guide covering **Gang of Four (GoF)** patterns, **Concurrency**, **Software Architecture**, and **Modern C++ Idioms**.

---

## 📑 Table of Contents
- [1. Design Patterns (GoF + Additional)](#-1-design-patterns-gof--additional)
  - [Creational Patterns](#creational-patterns)
  - [Structural Patterns](#structural-patterns)
  - [Behavioral Patterns](#behavioral-patterns)
- [2. Concurrency Patterns](#-2-concurrency-patterns)
- [3. Architectural Patterns](#-3-architectural-patterns)
- [4. C++ Idioms and Techniques](#-4-c-idioms-and-techniques)

---

## 🎨 1. Design Patterns (GoF + Additional)
*23 classic Gang of Four (GoF) patterns alongside essential additional patterns.*

### Creational Patterns
> *Focus on object creation mechanisms, trying to create objects in a manner suitable to the situation.*

| # | Pattern | Core Intent / Summary |
| :- | :--- | :--- |
| **1** | **Singleton** | Ensures a class has only one instance and provides a global point of access to it. |
| **2** | **Factory** *(Method)* | Defines an interface for creating an object, letting subclasses decide which class to instantiate. |
| **3** | **Abstract Factory** | Provides an interface for creating families of related or dependent objects without specifying concrete classes. |
| **4** | **Builder** | Separates the construction of a complex object from its representation so the same process can create different representations. |
| **5** | **Prototype** | Specifies the kinds of objects to create using a prototypical instance, and creates new objects by copying this prototype. |
| **6** | **Object Pool** *(Additional)* | Reuses initialized objects that are expensive to create rather than allocating and destroying them on demand. |

### Structural Patterns
> *Ease design by identifying a simple way to realize relationships among entities.*

| # | Pattern | Core Intent / Summary |
| :- | :--- | :--- |
| **1** | **Adapter** | Converts the interface of a class into another interface clients expect, letting incompatible classes work together. |
| **2** | **Proxy** | Provides a surrogate or placeholder for another object to control access, add lazy initialization, or log requests. |
| **3** | **Decorator** | Attaches additional responsibilities to an object dynamically as a flexible alternative to subclassing. |
| **4** | **Bridge** | Decouples an abstraction from its implementation so that the two can vary independently. |
| **5** | **Composite** | Composes objects into tree structures to represent part-whole hierarchies uniformly. |
| **6** | **Facade** | Provides a unified, simplified interface to a set of interfaces in a complex subsystem. |
| **7** | **Flyweight** | Uses sharing to support large numbers of fine-grained objects efficiently by minimizing memory usage. |

### Behavioral Patterns
> *Identify common communication patterns among objects and realize these patterns.*

| # | Pattern | Core Intent / Summary |
| :- | :--- | :--- |
| **1** | **Observer** | Defines a one-to-many dependency so that when one object changes state, all its dependents are notified automatically. |
| **2** | **Strategy** | Defines a family of algorithms, encapsulates each one, and makes them interchangeable at runtime. |
| **3** | **Command** | Encapsulates a request as an object, thereby letting you parameterize clients, queue requests, and support undoable operations. |
| **4** | **State** | Allows an object to alter its behavior when its internal state changes, appearing to change its class. |
| **5** | **Chain of Responsibility** | Avoids coupling the sender of a request to its receiver by giving more than one object a chance to handle the request. |
| **6** | **Mediator** | Defines an object that encapsulates how a set of objects interact, promoting loose coupling. |
| **7** | **Memento** | Captures and externalizes an object's internal state without violating encapsulation so it can be restored later. |
| **8** | **Visitor** | Represents an operation to be performed on elements of an object structure without changing the classes on which it operates. |
| **9** | **Template Method** | Defines the skeleton of an algorithm in an operation, deferring some steps to subclasses. |
| **10** | **Iterator** | Provides a way to access the elements of an aggregate object sequentially without exposing its underlying representation. |
| **11** | **Interpreter** | Given a language, defines a representation for its grammar along with an interpreter that uses the representation to interpret sentences. |
| **12** | **Null Object** *(Additional)* | Replaces `null` references with a default object that exhibits neutral ("do nothing") behavior. |
| **13** | **Callback** *(Additional)* | Passes executable code (function pointer, lambda, functor) as an argument to other code to be invoked at a later time. |

---

## ⚡ 2. Concurrency Patterns
> *Design patterns that deal with multi-threaded programming paradigms and synchronization.*

- [ ] **1. Producer-Consumer**
  - Decouples threads that produce data from threads that consume data using a shared, thread-safe buffer/queue.
- [ ] **2. Active Object**
  - Decouples method execution from method invocation for objects that each reside in their own thread of control.
- [ ] **3. Monitor Object**
  - Synchronizes concurrent method execution to ensure that only one method at a time runs within an object, using condition variables for coordination.
- [ ] **4. Read-Write Lock**
  - Allows concurrent read access to a shared resource while requiring exclusive access for write operations.
- [ ] **5. Double-Checked Locking**
  - Reduces the overhead of acquiring a lock by testing the locking criterion first without synchronization before acquiring the lock.
- [ ] **6. Thread Pool**
  - Maintains a pool of pre-instantiated worker threads waiting for tasks to be allocated for concurrent execution.
- [ ] **7. Half-Sync/Half-Async**
  - Decouples asynchronous I/O processing from synchronous task processing in concurrent systems, connected via a queueing layer.
- [ ] **8. Leader-Follower**
  - Provides an efficient concurrency model where multiple threads take turns sharing a set of event sources (one leader detects events, promotes a new leader, and processes the event).
- [ ] **9. Scheduler**
  - Explicitly controls the order in which threads are permitted to execute single-threaded code using deterministic scheduling policies.

---

## 🏛️ 3. Architectural Patterns
> *High-level structural templates for organizing entire software systems and component communication.*

| # | Pattern | Description & Use Case |
| :- | :--- | :--- |
| **1** | **Dependency Injection** | Supplies an object's dependencies from the outside rather than creating them internally, enabling Inversion of Control (IoC) and easier unit testing. |
| **2** | **Publisher-Subscriber** | An asynchronous messaging pattern where publishers categorize messages into topics without knowledge of subscribers. |
| **3** | **Reactor** | An event-handling pattern for handling service requests delivered concurrently to a service handler by one or more inputs (demultiplexing). |
| **4** | **Service Locator** | Uses a central registry ("Service Locator") to resolve dependencies and return service instances upon request. |
| **5** | **Event Bus** | A centralized mechanism allowing different components to communicate via events without explicit dependencies on one another. |
| **6** | **Event Sourcing** | Captures all changes to an application state as an immutable sequence of events rather than just storing the current state. |

---

## ⚙️ 4. C++ Idioms and Techniques
> *Language-specific best practices and idioms leveraging C++'s type system, deterministic destruction, and templates.*

### 1. RAII *(Resource Acquisition Is Initialization)*
Binds the life cycle of a resource (heap memory, file handles, mutexes, sockets) to the lifetime of a stack-allocated object. Resources are acquired in the constructor and deterministically released in the destructor.

### 2. Pimpl *(Pointer to Implementation)*
Hides implementation details of a class by placing private data members and methods into a separate struct/class accessed via a smart pointer (`std::unique_ptr`), reducing compilation dependencies and preserving ABI compatibility.

### 3. CRTP *(Curiously Recurring Template Pattern)*
A class `Derived` inherits from a class template `Base<Derived>`. Enables **static polymorphism** (compile-time dispatch) without the runtime overhead of virtual tables (`vtable`).

### 4. Type Erasure
Provides a single uniform interface to wrap disparate concrete types that do not share a common base class (e.g., `std::function`, `std::any`), combining template flexibility with runtime polymorphism.

### 5. Copy-on-Write *(CoW)*
An optimization strategy where multiple callers share the same underlying resource pointer until one of them attempts to modify it, at which point a private copy is created.

### 6. State Machine
Models complex stateful logic cleanly using either runtime polymorphism (State pattern), `std::variant` + `std::visit`, or compile-time template state transitions.