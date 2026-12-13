---
author: C/C++ • Linux • QNX • Embedded Systems
subtitle: From memory fundamentals to advanced embedded-system memory
  concepts
title: Embedded C/C++ Memory Management --- Complete Study Notes
---

# Embedded C/C++ Memory Management

> **Study guide:** A structured reference covering memory fundamentals,
> pointers, dynamic allocation, C++ memory management, operating-system
> memory, multithreading, debugging, and embedded memory management.

## Contents

1.  [Memory Fundamentals](#1-memory-fundamentals)
2.  [Pointers and Arrays](#2-pointers-and-arrays)
3.  [Dynamic Allocation in C and C++](#3-dynamic-allocation-in-c-and-c)
4.  [C++ Memory Management](#4-c-memory-management)
5.  [Advanced C++ Memory](#5-advanced-c-memory)
6.  [Operating-System Memory](#6-operating-system-memory)
7.  [Multithreading and Memory
    Debugging](#7-multithreading-and-memory-debugging)
8.  [Embedded Memory Management](#8-embedded-memory-management)
9.  [Embedded Memory Management --- Additional
    Topics](#9-embedded-memory-management--additional-topics)

------------------------------------------------------------------------

## 1. Memory Fundamentals

### 1.1 Volatile Memory

Volatile memory requires continuous power to retain stored data. When
power is OFF, data is lost.

**Examples:**

-   **RAM (Random Access Memory):** Temporary memory used to store
    currently running programs and data.
-   **SRAM (Static RAM):** Fast memory that does not need refreshing;
    commonly used in cache.
-   **DRAM (Dynamic RAM):** Memory that needs continuous refreshing to
    retain data; commonly used as main RAM.
-   **Cache memory:** Small, high-speed memory that stores frequently
    accessed data for faster CPU access.

### 1.2 Non-Volatile Memory

Non-volatile memory retains stored data even when power is OFF.

**Examples:**

-   **ROM (Read Only Memory):** Stores permanent data and instructions,
    even when power is OFF.
-   **Flash Memory:** Non-volatile memory that can be electrically
    erased and rewritten. Example: USB drive.
-   **EEPROM (Electrically Erasable Programmable Read-Only Memory):**
    Memory that can be electrically erased and rewritten byte by byte.
-   **SSD (Solid State Drive):** Storage device that uses flash memory
    to store data.
-   **HDD (Hard Disk Drive):** Storage device that uses magnetic disks
    to store data.

### 1.3 Memory Address

A unique address identifying a memory location.

### 1.4 Address Space

The range of addresses a process or system can access.

### 1.5 Process Memory Layout

The organization of memory into text, data, BSS, heap, and stack.

### 1.6 Stack

Stores function-call information and automatic local variables.

### 1.7 Heap

Used for dynamically allocated memory.

### 1.8 Global Variable

A variable declared outside all functions.

### 1.9 Static Variable

A variable with static storage duration; it retains its value throughout
program execution.

### 1.10 Local Variable

A variable declared inside a function or block.

------------------------------------------------------------------------

## 2. Pointers and Arrays

### 2.1 Pointer

A variable that stores the memory address of another variable.

### 2.2 Address Operator (`&`)

Returns the memory address of a variable.

### 2.3 Dereference Operator (`*`)

Accesses the value stored at a pointer's address.

### 2.4 Pointer Arithmetic

Performing operations such as increment and decrement on pointers to
navigate memory elements.

### 2.5 Double Pointer

A pointer that stores the address of another pointer.

### 2.6 Array

A collection of elements of the same data type stored in contiguous
memory locations.

### 2.7 Array and Pointer

An array name usually converts into a pointer to its first element.

### 2.8 String

A sequence of characters terminated by a null character (`'\0'`) in
C-style strings.

### 2.9 Dynamic Array

An array whose memory is allocated at runtime.

### 2.10 Function Pointer

A pointer that stores the address of a function.

### 2.11 Pointer to Const Data (`const int *ptr`)

The pointer can point to another address, but the value cannot be
modified through that pointer.

### 2.12 Const Pointer (`int *const ptr`)

The pointer cannot point to another address, but it can modify the value
it points to.

### 2.13 Const Pointer to Const Data (`const int *const ptr`)

The pointer cannot change its address, and the value cannot be modified
through that pointer.

### 2.14 `unique_ptr`

A smart pointer that provides exclusive ownership of a dynamically
allocated object.

### 2.15 `shared_ptr`

A smart pointer that allows multiple pointers to share ownership of an
object using reference counting.

### 2.16 `weak_ptr`

A smart pointer that provides non-owning access to an object managed by
`shared_ptr` without increasing its reference count.

------------------------------------------------------------------------

## 3. Dynamic Allocation in C and C++

### 3.1 `malloc()`

Allocates a specified amount of memory without initializing its
contents.

### 3.2 `calloc()`

Allocates memory for multiple elements and initializes all allocated
bytes to zero.

### 3.3 `realloc()`

Changes the size of previously allocated memory.

### 3.4 `free()`

Releases dynamically allocated memory.

### 3.5 `new`

Allocates memory dynamically in C++ and calls the object's constructor.

### 3.6 `delete`

Releases dynamically allocated memory allocated using `new`.

### 3.7 `new[]` and `delete[]`

Allocate and release memory for dynamically allocated arrays in C++.

### 3.8 Allocation Failure

Occurs when the requested memory cannot be allocated.

### 3.9 Memory Leak

Occurs when allocated memory is not released and becomes inaccessible.

### 3.10 Dangling Pointer

A pointer that refers to memory whose lifetime has ended.

### 3.11 Buffer Overflow

Occurs when a program accesses memory beyond the allocated buffer
boundaries.

------------------------------------------------------------------------

## 4. C++ Memory Management

### 4.1 Constructors

Special member functions that initialize objects when they are created.

### 4.2 Destructors

Special member functions that automatically execute when an object is
destroyed to release resources.

### 4.3 Object Lifetime

The period between an object's creation and its destruction.

### 4.4 RAII (Resource Acquisition Is Initialization)

A resource-management technique where resources are acquired during
object construction and released during object destruction.

**Examples:** `unique_ptr`, `shared_ptr`, and other resource-managing
C++ objects.

### 4.5 Move Semantics

Transfers resources from one object to another instead of copying them,
improving performance and avoiding unnecessary allocations.

### 4.6 Shallow Copy

Copies member values directly, including pointer addresses, without
duplicating dynamically allocated memory.

### 4.7 Deep Copy

Creates an independent copy of dynamically allocated resources.

### 4.8 Copy Constructor

Creates a new object by copying an existing object.

### 4.9 Copy Assignment Operator

Copies the contents of an existing object into another already-created
object.

### 4.10 Move Constructor

Transfers resources from a temporary or movable object to a newly
created object.

### 4.11 Move Assignment Operator

Transfers resources from one existing object to another existing object.

### 4.12 Lvalue and Rvalue

An lvalue refers to an object with an identifiable location, while an
rvalue generally represents a temporary value.

### 4.13 `std::move()`

Converts an expression into an rvalue reference to enable move
operations.

### 4.14 Memory Fragmentation

Occurs when free memory becomes divided into small, scattered blocks,
making large allocations difficult.

### 4.15 Alignment

Ensures objects are stored at memory addresses suitable for their data
types.

### 4.16 Placement `new`

Constructs an object in an already allocated memory location without
allocating new memory.

### 4.17 Rule of Three

If a class defines a destructor, copy constructor, or copy assignment
operator, it may need all three.

### 4.18 Rule of Five

Extends the Rule of Three by including the move constructor and move
assignment operator.

### 4.19 Rule of Zero

Prefer classes that do not manually manage resources and rely on
standard library types for automatic resource management.

------------------------------------------------------------------------

## 5. Advanced C++ Memory

### 5.1 Stack and Heap Allocation Internals

Explains how memory is allocated, organized, and released in stack and
heap regions.

### 5.2 Custom Allocators

User-defined memory-allocation strategies to control how memory is
allocated and released.

### 5.3 Memory Alignment

Ensures objects are stored at memory addresses suitable for their data
types.

### 5.4 Object Layout and Padding

Explains how class and structure members are arranged in memory and how
padding bytes are added for alignment.

### 5.5 Memory Pools

Pre-allocates a large memory block and divides it into smaller blocks
for efficient allocation and deallocation.

### 5.6 Heap Fragmentation

Occurs when free heap memory becomes divided into small, scattered
blocks, making large allocations difficult.

### 5.7 Memory Mapping (`mmap`)

Maps files or physical memory regions into a process's virtual address
space.

### 5.8 Virtual Memory

Provides processes with their own virtual address spaces, mapped to
physical memory.

### 5.9 Memory Protection

Prevents unauthorized or invalid memory access between processes or
memory regions.

### 5.10 Stack Overflow

Occurs when stack memory usage exceeds its available capacity.

### 5.11 Memory-Mapped I/O

Allows software to communicate with hardware devices through specific
memory addresses.

### 5.12 Cache Locality

Improves performance by accessing data that is stored close together in
memory.

### 5.13 Cache Coherency

Ensures multiple CPU cores or processors maintain a consistent view of
shared cached memory.

### 5.14 Memory Barriers (Memory Fences)

Control the ordering of memory operations between threads and CPU cores.

### 5.15 Atomic Operations

Perform indivisible operations on shared variables to support safe
concurrent access.

### 5.16 Undefined Behavior (Memory-Related)

Occurs when a program performs invalid memory operations, such as
use-after-free or out-of-bounds access.

### 5.17 Use-After-Free

Occurs when a program accesses memory after it has been released.

### 5.18 Memory Sanitizers

Tools such as AddressSanitizer (ASan) help detect memory errors during
program execution.

### 5.19 Endianness

Defines the byte order used to represent multi-byte data types in
memory.

### 5.20 Custom Deleters

A custom deleter is a user-defined cleanup operation that tells a smart pointer how to release a resource.

### 5.21 Copy elision

Copy elision is a C++ compiler optimization that avoids unnecessary copying or moving of objects.
It improves performance by constructing objects directly in their final destination.
Copying large objects can consume unnecessary CPU time and memory bandwidth.
Copy elision avoids certain unnecessary copies.

------------------------------------------------------------------------

## 6. Operating-System Memory

### 6.1 Virtual Memory

-   A memory-management technique that gives each process its own
    virtual address space.
-   Virtual addresses are translated into physical RAM addresses by the
    MMU.
-   Provides memory isolation and allows processes to use memory
    independently.

### 6.2 Physical Memory

-   The actual RAM installed in a computer or embedded system.
-   Stores currently running programs and their data.
-   Physical memory is divided into fixed-size frames for paging.

### 6.3 MMU (Memory Management Unit)

-   A hardware component in the processor responsible for
    virtual-to-physical address translation.
-   Uses page tables to identify the corresponding physical memory
    location.
-   Also enforces memory access permissions such as read, write, and
    execute.

### 6.4 Page Tables

-   Data structures maintained by the operating system to map virtual
    memory pages to physical memory frames.
-   Store address mappings and access permissions.
-   Help the MMU perform address translation.

### 6.5 Paging

-   A memory-management technique that divides virtual memory into
    fixed-size pages and physical memory into frames.
-   Pages can be stored in any available physical frames.
-   Allows efficient memory allocation without requiring contiguous
    physical memory.

### 6.6 Page Fault

-   Occurs when a process accesses a virtual memory page that is not
    currently mapped or available as required.
-   The OS handles the fault by loading the required page, resolving the
    mapping, or reporting an invalid access.
-   Page faults can be normal operations and do not always indicate an
    error.

### 6.7 Memory Mapping

-   Maps files, shared memory, or device memory into a process's virtual
    address space.
-   Allows applications to access mapped regions using normal memory
    operations.
-   Commonly implemented using the Linux `mmap()` system call.

### 6.8 Shared Memory

-   Allows multiple processes to access the same physical memory region
    through their virtual address spaces.
-   Used for fast Inter-Process Communication (IPC).
-   Requires synchronization mechanisms such as mutexes or semaphores
    when processes modify shared data.

### 6.9 Linux `/proc` Memory Inspection

-   `/proc` is a virtual filesystem that provides system and process
    information.
-   It helps inspect memory usage, process address spaces, and memory
    mappings.

**Important files:**

  File                 Purpose
  -------------------- -----------------------------------------
  `/proc/meminfo`      Overall system memory information
  `/proc/PID/status`   Process memory statistics
  `/proc/PID/maps`     Process virtual memory mappings
  `/proc/PID/smaps`    Detailed memory usage of mapped regions

### 6.10 Demand Paging

-   A technique in which memory pages are loaded into physical RAM only
    when a process accesses them.
-   Avoids loading unnecessary pages during program startup.
-   If an accessed page is unavailable, a page fault occurs and the OS
    loads it.

### 6.11 Swap Memory

-   Uses storage space, such as an SSD or disk, to hold memory pages
    moved out of physical RAM.
-   Helps the OS manage memory when RAM becomes insufficient.
-   Accessing swapped-out pages is slower than accessing RAM.

### 6.12 TLB (Translation Lookaside Buffer)

-   A small, high-speed cache inside the processor that stores recently
    used virtual-to-physical address translations.
-   The processor checks the TLB before accessing page tables.
-   A TLB hit provides faster address translation, while a TLB miss
    requires another translation lookup.

### 6.13 Copy-on-Write (COW)

-   Allows multiple processes to share the same physical memory pages
    until one process modifies a page.
-   When modification occurs, the OS creates a separate copy for the
    modifying process.
-   Reduces unnecessary memory copying and saves RAM.
-   Commonly used when creating processes with `fork()` in Linux.

### 6.14 Memory Protection

-   Prevents processes from accessing memory regions without the
    required permissions.
-   Controls read, write, and execute permissions for memory regions.
-   Helps prevent one process from accidentally modifying another
    process's memory.

### 6.15 Process Address Space

-   Represents the virtual memory regions available to a process.

**Commonly contains:**

  -----------------------------------------------------------------------
  Region                              Purpose
  ----------------------------------- -----------------------------------
  Text                                Program instructions

  Data                                Initialized global and static
                                      variables

  BSS                                 Uninitialized or zero-initialized
                                      global and static variables

  Heap                                Dynamically allocated memory

  Stack                               Function calls and local automatic
                                      variables

  Memory mappings                     Shared libraries, mapped files, and
                                      other mapped regions
  -----------------------------------------------------------------------

### 6.16 Kernel Space and User Space

-   Divides operating-system memory and execution privileges into two
    areas.
-   **User Space:** Where normal applications execute with restricted
    access to system resources.
-   **Kernel Space:** Where the OS kernel and kernel-level device
    drivers execute with privileged access.
-   Applications use system calls to request services from the kernel.

### 6.17 Anonymous Memory

-   Memory that is not directly backed by a regular file on disk.
-   Commonly used for heap allocations, stack memory, and private memory
    mappings.
-   Usually initialized to zero when newly provided to a process.

### 6.18 Memory Overcommit

-   Allows the OS to allocate or promise more virtual memory than the
    currently available physical RAM and swap capacity.
-   Physical memory may be provided only when the application actually
    accesses the allocated memory.
-   Excessive memory usage can cause memory pressure or trigger the OOM
    killer.

### 6.19 Huge Pages

-   Uses larger-than-normal memory pages to manage large memory regions
    efficiently.
-   Reduces the number of page-table entries required.
-   Can improve address-translation performance and reduce TLB pressure.

### 6.20 Memory Reclamation

-   The process of recovering memory pages so they can be reused by the
    operating system.
-   The OS may reclaim unused file-cache pages, write dirty pages to
    storage, or swap out eligible anonymous pages.
-   Helps maintain available memory when the system experiences memory
    pressure.

### 6.21 Memory Sharing and IPC

-   IPC (Inter-Process Communication) allows separate processes to
    exchange information.
-   Shared memory is one of the fastest IPC mechanisms because processes
    access a common memory region.
-   Common mechanisms include POSIX shared memory, System V shared
    memory, and memory-mapped files.
-   Synchronization is required when multiple processes access shared
    data concurrently.

### 6.22 OOM Killer (Out-Of-Memory Killer)

-   A Linux kernel mechanism that terminates selected processes when the
    system cannot recover enough memory.
-   Selects processes based on factors such as memory usage and OOM
    scoring.
-   Helps recover memory and prevent the entire system from becoming
    unusable.

------------------------------------------------------------------------

## 7. Multithreading and Memory Debugging

### 7.1 Thread Stack

-   Each thread generally has its own stack for storing local variables,
    function calls, and return addresses.
-   Stack size is usually configured when the thread is created.

### 7.2 Shared Memory

-   Memory accessible by multiple threads or processes.
-   Allows threads to exchange data without creating separate copies.

### 7.3 Data Races

-   Occur when multiple threads access the same memory location
    concurrently, at least one access is a write, and there is no proper
    synchronization.
-   Can cause unpredictable program behavior.

### 7.4 Object Ownership

-   Defines which component or object is responsible for managing an
    object's lifetime.
-   Proper ownership prevents memory leaks and dangling pointers.

### 7.5 AddressSanitizer (ASan)

-   A compiler-based memory-error detection tool.
-   Detects buffer overflows, use-after-free, stack-use-after-return,
    and other memory errors.

### 7.6 Valgrind

-   A memory-debugging and profiling tool.
-   Memcheck can detect memory leaks, invalid memory accesses, and use
    of uninitialized memory.

### 7.7 GDB Memory Debugging

-   GDB is a debugger used to inspect program execution and memory.
-   Helps examine variables, pointers, memory addresses, stack frames,
    and crashes.
-   Useful commands include `print`, `x`, `bt`, and `info locals`.

### 7.8 Mutex

-   A synchronization mechanism that allows only one thread at a time to
    access a protected critical section.
-   Prevents concurrent modifications of shared data.

### 7.9 Semaphore

-   A synchronization mechanism that controls access to a shared
    resource using a counter.
-   Useful for coordinating threads and signaling events.

### 7.10 Atomic Variables

-   Variables that support indivisible operations without requiring a
    traditional mutex for those operations.
-   Useful for thread-safe counters, flags, and state management.

### 7.11 Race Condition

-   Occurs when program behavior depends on the unpredictable timing or
    ordering of multiple threads.
-   Can result in incorrect results when operations happen in an
    unexpected order.

### 7.12 Deadlock

-   Occurs when two or more threads wait indefinitely for resources held
    by each other.
-   Commonly caused by incorrect mutex-locking order.

### 7.13 Livelock

-   Occurs when threads continuously respond to each other but cannot
    make useful progress.
-   Unlike deadlock, threads remain active.

### 7.14 Condition Variable

-   Allows threads to wait until a particular condition becomes true.
-   Commonly used with mutexes for thread coordination.

### 7.15 Thread Synchronization

-   Coordinates multiple threads to safely access shared resources.
-   Uses mutexes, semaphores, condition variables, and atomic
    operations.

### 7.16 Thread Safety

-   Ensures that code works correctly when accessed by multiple threads
    simultaneously.
-   Requires proper synchronization and safe handling of shared data.

### 7.17 Critical Section

-   A section of code that accesses shared resources.
-   Must be protected when concurrent access could cause data
    corruption.

### 7.18 Stack Overflow

-   Occurs when a thread exceeds its available stack memory.
-   Can be caused by deep recursion or large local variables.

### 7.19 Memory Visibility

-   Describes whether changes made by one thread become visible to other
    threads.
-   Atomic operations and synchronization mechanisms establish the
    required visibility guarantees.

### 7.20 False Sharing

-   Occurs when different threads modify separate variables located on
    the same CPU cache line.
-   Can reduce performance because cache-line ownership must be
    coordinated between CPU cores.

### 7.21 ThreadSanitizer (TSan)

-   A compiler-based debugging tool that detects data races and certain
    synchronization errors.
-   Useful for identifying unsafe concurrent memory access.

### 7.22 Undefined Behavior

-   Occurs when a program performs operations for which the C++ standard
    provides no defined behavior.
-   Examples include use-after-free, out-of-bounds access, and certain
    unsynchronized data races.

### 7.23 Memory Leak Detection

-   Identifies dynamically allocated memory that is not properly
    released.
-   Tools such as Valgrind and AddressSanitizer help investigate memory
    leaks.

### 7.24 Heap Corruption

-   Occurs when a program incorrectly modifies heap memory or allocator
    metadata.
-   Common causes include buffer overflows, double free, and invalid
    pointer operations.

### 7.25 Core Dump

-   A file containing information about a process when it crashes.
-   Can be analyzed using GDB to investigate the crash location, stack
    trace, and memory state.

### 7.26 Stack Trace

-   Shows the sequence of function calls leading to the current
    execution point or crash.
-   Helps identify where an error occurred.

### 7.27 Memory Profiling

-   Measures memory consumption and allocation behavior during program
    execution.
-   Helps identify memory leaks, excessive allocations, and performance
    issues.

### 7.28 Thread Lifecycle

-   Describes the stages of a thread: creation, execution, waiting, and
    termination.
-   Proper thread termination and joining help prevent resource leaks.

### 7.29 Lock Contention

-   Occurs when multiple threads compete for the same lock.
-   Can reduce performance because threads spend time waiting.

### 7.30 RAII-Based Thread Synchronization

-   Uses C++ objects such as `std::lock_guard` and `std::unique_lock` to
    manage mutex locking and unlocking automatically.
-   Helps prevent forgotten unlock operations and resource-management
    errors.

------------------------------------------------------------------------

## 8. Embedded Memory Management

### 8.1 RTOS Memory Management

-   Explains how a Real-Time Operating System manages memory for tasks,
    threads, and system resources.
-   Focuses on predictable memory allocation and efficient resource
    usage.

### 8.2 QNX Memory Management

-   Explains how QNX manages process memory, virtual address spaces,
    memory protection, and shared memory.
-   Supports isolated processes and controlled memory access.

### 8.3 Real-Time Memory Constraints

-   Real-time systems require predictable memory allocation and
    execution times.
-   Memory operations should avoid unpredictable delays and excessive
    fragmentation.

### 8.4 Static Memory Allocation

-   Allocates memory at compile time or through static storage duration.
-   Provides predictable memory usage and avoids runtime allocation
    overhead.

### 8.5 DMA (Direct Memory Access)

-   Allows hardware devices to transfer data directly to or from memory
    without continuous CPU involvement.
-   Commonly used for camera frames and high-speed data transfers.

### 8.6 DMA Buffers

-   Memory regions used by DMA-capable hardware for transferring data.
-   Must satisfy hardware requirements such as alignment,
    addressability, and cache-coherency constraints.

### 8.7 Cache Memory

-   Small, high-speed memory that stores frequently accessed data close
    to the CPU.
-   Reduces access time compared with main RAM.

### 8.8 Cache Coherency

-   Ensures that CPU caches and other memory-accessing devices observe
    consistent data.
-   Important when CPUs and DMA hardware access the same buffers.

### 8.9 Memory-Mapped I/O (MMIO)

-   Allows software to access hardware registers through specific memory
    addresses.
-   Commonly used to control embedded peripherals and devices.

### 8.10 Memory Alignment

-   Ensures that data is stored at memory addresses suitable for the
    processor or hardware requirements.
-   Important for performance, correct memory access, and DMA
    operations.

### 8.11 Stack Size Configuration

-   Defines the amount of stack memory available to a thread or task.
-   Incorrect sizing can cause stack overflow or unnecessary memory
    consumption.

### 8.12 Heap Management

-   Controls dynamic memory allocation and deallocation during program
    execution.
-   Important for preventing memory leaks and heap fragmentation.

### 8.13 Memory-Mapped Device Buffers

-   Maps device-related memory into a process or kernel address space.
-   Allows software to access hardware buffers through memory mappings.

### 8.14 Shared Memory Buffers

-   Memory regions shared between multiple processes for exchanging
    large amounts of data.
-   Useful in camera pipelines and other high-throughput embedded
    applications.

### 8.15 Zero-Copy Memory

-   Reduces unnecessary data copying by allowing components to access
    the same memory buffer.
-   Improves performance in high-bandwidth systems such as
    camera-processing pipelines.

### 8.16 Memory Bandwidth

-   Represents the amount of data that can be transferred between memory
    and processing components per unit of time.
-   Important for handling high-resolution camera frames and real-time
    workloads.

### 8.17 Memory Latency

-   The time required to complete a memory access.
-   Lower memory latency helps improve application responsiveness.

### 8.18 MPU (Memory Protection Unit)

-   A hardware component that defines memory access permissions for
    different memory regions.
-   Commonly used in microcontrollers and embedded systems without a
    full MMU.

### 8.19 MMU in Embedded Systems

-   Translates virtual addresses into physical addresses and provides
    memory protection.
-   Commonly used in application processors running Linux or QNX.

### 8.20 Interrupt Stack

-   Memory used to handle interrupt execution, depending on the
    processor and RTOS architecture.
-   Must be sized to handle interrupt processing safely.

### 8.21 Memory Protection Between Tasks

-   Prevents one task or process from accessing memory belonging to
    another without permission.
-   Improves system reliability and fault isolation.

### 8.22 Memory Reservation

-   Reserves specific memory regions for applications, hardware, or
    system components.
-   Useful for DMA buffers, shared memory, and dedicated embedded
    resources.

### 8.23 Memory Leak Detection in Embedded Systems

-   Identifies memory allocations that are not properly released.
-   Helps prevent gradual memory exhaustion during long-running
    operation.

### 8.24 Memory Footprint

-   Represents the total memory consumed by an application or system
    component.
-   Includes code, global data, heap, stack, and other memory mappings.

### 8.25 Power-of-Two Alignment

-   Aligns memory addresses to boundaries such as 8, 16, 32, or 64
    bytes.
-   Commonly required by processors, DMA engines, and hardware
    interfaces.

### 8.26 Memory Initialization

-   Initializes memory regions before application execution.
-   Includes zero-initializing BSS, initializing global data, and
    preparing memory pools.

### 8.27 Deterministic Memory Allocation

-   Ensures memory allocation and deallocation have predictable
    execution times.
-   Important for meeting real-time deadlines.

### 8.28 Watchdog and Memory Failure Handling

-   Uses watchdog mechanisms and error-handling strategies to recover
    from serious system failures.
-   Helps maintain system reliability when memory-related faults occur.

### 8.29 Embedded Memory Debugging

-   Uses debugging tools and system information to investigate memory
    problems.
-   Includes stack analysis, heap tracking, memory maps, and crash-dump
    analysis.

------------------------------------------------------------------------

## 9. Embedded Memory Management --- Additional Topics

### 9.1 Linker Script

Defines how program sections such as text, data, BSS, and stack are
placed into specific memory regions.

### 9.2 Memory Map

Describes the memory address ranges assigned to RAM, ROM, Flash,
peripherals, and other hardware resources.

### 9.3 Bootloader Memory Management

Handles memory initialization and prepares RAM before transferring
control to the application.

### 9.4 TCM (Tightly Coupled Memory)

High-speed memory directly connected to the processor, commonly used for
time-critical code and data.

### 9.5 ECC Memory (Error-Correcting Code)

Detects and corrects certain memory errors to improve system
reliability.

### 9.6 IOMMU (I/O Memory Management Unit)

Translates and controls memory addresses used by DMA-capable devices.

### 9.7 Physically Contiguous Memory

A continuous region of physical RAM required by certain hardware devices
and DMA operations.

### 9.8 Cache Maintenance Operations

Operations such as cache clean, invalidate, and flush that maintain data
consistency between CPU caches and memory.

### 9.9 Memory Locking

Keeps selected memory pages in RAM to prevent them from being swapped
out.

Useful for applications requiring predictable memory access.

### 9.10 RTOS Heap Allocation Strategies

Different techniques used by RTOS systems to allocate memory, such as
fixed-size blocks, best-fit, and first-fit allocation.

### 9.11 Stack Watermarking

Tracks the maximum stack usage of a thread or task to help identify
insufficient stack allocation.

### 9.12 Stack Guard Region

Uses a protected memory region to detect stack overflow or invalid stack
access.

### 9.13 Reserved Memory

Memory regions reserved for specific hardware devices, applications, or
system components.

### 9.14 Memory Bus Architecture

Describes how the CPU, RAM, DMA controllers, and peripherals communicate
through memory buses.

### 9.15 Memory Bandwidth Optimization

Improves data-transfer efficiency by reducing unnecessary memory
accesses and data copying.

### 9.16 Memory Retention

Maintains selected memory contents during low-power or sleep states,
depending on hardware support.

### 9.17 Secure Memory

Protects sensitive data using hardware-based memory isolation and
access-control mechanisms.

### 9.18 Memory Leak Monitoring

Tracks memory allocation and deallocation over time to identify gradual
memory consumption in long-running systems.

------------------------------------------------------------------------

## Quick Revision Checklist

-   [ ] Memory fundamentals
-   [ ] Pointers and arrays
-   [ ] Dynamic allocation in C and C++
-   [ ] C++ memory management
-   [ ] Advanced C++ memory
-   [ ] Operating-system memory
-   [ ] Multithreading and memory debugging
-   [ ] Embedded memory management
-   [ ] Additional embedded memory topics

> **Study tip:** Learn the fundamentals first, then practice each
> concept with small C/C++ programs. For embedded development, pay
> particular attention to memory alignment, stack and heap usage, DMA,
> cache coherency, shared memory, memory protection, and deterministic
> allocation.
