1. ## **Memory fundamentals :**

   1. ##### Volatile Memory :
      * Volatile memory requires continuous power to retain stored data. When power is OFF, data is lost.
      Examples:
      • RAM(Random Access Memory): Temporary memory used to store currently running programs and data.
      • SRAM(Static RAM): Fast memory that does not need refreshing; commonly used in cache.
      • DRAM(Dynamic RAM): Memory that needs continuous refreshing to retain data; commonly used as main RAM.
      • Cache memory: Small, high-speed memory that stores frequently accessed data for faster CPU access.

   2. ##### Non-Volatile Memory :
      * Non-volatile memory retains stored data even when power is OFF.
      Examples:
      • ROM (Read Only Memory): Stores permanent data and instructions, even when power is OFF.
      • Flash Memory: Non-volatile memory that can be electrically erased and rewritten. Example: USB drive.
      • EEPROM(Electrically Erasable Programmable Read-Only Memory): Memory that can be electrically erased and rewritten byte by byte.
      • SSD (Solid State Drive): Storage device that uses flash memory to store data.
      • HDD (Hard Disk Drive): Storage device that uses magnetic disks to store data.

   3. ##### Memory address	:
      * Unique address identifying a memory location.

   4. ##### Address space :
      * Range of addresses a process or system can access.

   5. ##### Process memory layout :
      * Organization of memory into text, data, BSS, heap and stack.

   6. ##### Stack :
      * Stores function-call information and automatic local variables.

   7. ##### Heap :
      * Used for dynamically allocated memory.

   8. ##### Global variable :
      * Variable declared outside all functions.

   9. ##### Static variable :
      * Variable with static storage duration; retains its value throughout program execution.

   10. ##### Local variable :
      * Variable declared inside a function or block.

2. ## **Pointers and arrays :**

   1. ##### Pointer :
      * Variable that stores the memory address of another variable.

   2. ##### Address Operator (&) :
      * Returns the memory address of a variable.

   3. ##### Dereference Operator (*) :
      * Accesses the value stored at a pointer's address.

   4. #### Pointer Arithmetic :
      * Performing operations like increment and decrement on pointers to navigate memory elements.

   5. ##### Double Pointer :
      * Pointer that stores the address of another pointer.

   6. ##### Array :
      * Collection of elements of the same data type stored in contiguous memory locations.

   7. ##### Array and Pointer :
      * An array name usually converts into a pointer to its first element.

   8. ##### String :
      * Sequence of characters terminated by a null character ('\0') in C-style strings.

   9. ##### Dynamic Array :
      * Array whose memory is allocated at runtime.
   
   10. ##### Function Pointer :
      * Pointer that stores the address of a function.
   
   11. ##### Pointer to Const Data(const int *ptr) :
      * Pointer can point to another address, but cannot modify the value through that pointer.
   
   12. ##### Const Pointer (int *const ptr) :
      * Pointer cannot point to another address, but can modify the value it points to.
   
   13. ##### Const Pointer to Const Data (const int *const ptr) :
      * Pointer cannot change its address, and the value cannot be modified through that pointer.

   14. ##### unique_ptr :
      * Smart pointer that provides exclusive ownership of a dynamically allocated object.

   15. ##### shared_ptr :
      * Smart pointer that allows multiple pointers to share ownership of an object using reference counting.

   16. ##### weak_ptr :
      * Smart pointer that provides non-owning access to an object managed by shared_ptr without increasing its reference count.

3. ## **Dynamic allocation in C & C++ ** :

   1. ##### malloc() :
      * Allocates a specified amount of memory without initializing its contents.

   2. ##### calloc() :
      * Allocates memory for multiple elements and initializes all allocated bytes to zero.

   3. ##### realloc() :
      * Changes the size of previously allocated memory.

   4. ##### free() :
      * Releases dynamically allocated memory.
   
   5. ##### new :
      * Allocates memory dynamically in C++ and calls the object's constructor.

   6. ##### delete :
      * Releases dynamically allocated memory allocated using new.

   7. ##### new[] and delete[] :
      * Allocate and release memory for dynamically allocated arrays in C++.

   8. ##### Allocation Failure :
      * Occurs when the requested memory cannot be allocated.

   9. ##### Memory Leak :
      * Occurs when allocated memory is not released and becomes inaccessible.

   10. ##### Dangling Pointer :
      * Pointer that refers to memory whose lifetime has ended.

   11. ##### Buffer Overflow :
      * Occurs when a program accesses memory beyond the allocated buffer boundaries.

4. ## **C++ memory management : **

   1. ##### Constructors :
      * Special member functions that initialize objects when they are created.

   2. ##### Destructors :
      * Special member functions that automatically execute when an object is destroyed to release resources.

   3. ##### Object Lifetime :
      * Period between an object's creation and its destruction.

   4. ##### RAII (Resource Acquisition Is Initialization) :
      * A resource management technique where resources are acquired during object construction and released during object destruction.
      Example : unique_ptr, shared_ptr, weak_ptr

   5. ##### Move Semantics :
      * Transfers resources from one object to another instead of copying them, improving performance and avoiding unnecessary allocations.

   6. ##### Shallow Copy :
      * Copies member values directly, including pointer addresses, without duplicating dynamically allocated memory.

   7. ##### Deep Copy :
      * Creates an independent copy of dynamically allocated resources.

   8. ##### Copy Constructor :
      * Creates a new object by copying an existing object.

   9. ##### Copy Assignment Operator :
      * Copies the contents of an existing object into another already-created object.

   10. ##### Move Constructor :
      * Transfers resources from a temporary or movable object to a newly created object.

   11. ##### Move Assignment Operator :
      * Transfers resources from one existing object to another existing object.

   12. ##### Lvalue and Rvalue :
      * Lvalue refers to an object with an identifiable location, while rvalue generally represents a temporary value.

   13. ##### std::move() :
      * Converts an expression into an rvalue reference to enable move operations.

   14. ##### Memory Fragmentation :
      * Occurs when free memory becomes divided into small, scattered blocks, making large allocations difficult.
   
   15. ##### Alignment :
      * Ensures objects are stored at memory addresses suitable for their data types.

   16. ##### Placement new :
      * Constructs an object in an already allocated memory location without allocating new memory.
   
   17. ##### Rule of Three :
      * If a class defines a destructor, copy constructor, or copy assignment operator, it may need all three.

   18. ##### Rule of Five :
      * Extends Rule of Three by including move constructor and move assignment operator.
   
   19. ##### Rule of Zero :
      * Prefer classes that do not manually manage resources and rely on standard library types for automatic resource management.

5. ## **Advanced C++ memory :**

   1. ##### Stack and Heap Allocation Internals :
      * Explains how memory is allocated, organized, and released in stack and heap regions.

   2. ##### Custom Allocators :
      * User-defined memory allocation strategies to control how memory is allocated and released.

   3. ##### Memory Alignment :
      * Ensures objects are stored at memory addresses suitable for their data types.

   4. ##### Object Layout and Padding :
      * Explains how class and structure members are arranged in memory and how padding bytes are added for alignment.

   5. ##### Memory Pools :
      * Pre-allocates a large memory block and divides it into smaller blocks for efficient allocation and deallocation.

   6. ##### Heap Fragmentation :
      * Occurs when free heap memory becomes divided into small, scattered blocks, making large allocations difficult.

   7. ##### Memory Mapping (mmap) :
      * Maps files or physical memory regions into a process's virtual address space.

   8. ##### Virtual Memory :
      * Provides processes with their own virtual address spaces, mapped to physical memory.

   9. ##### Memory Protection :
      * Prevents unauthorized or invalid memory access between processes or memory regions.

   10. ##### Stack Overflow :
      * Occurs when stack memory usage exceeds its available capacity.

   11. ##### Memory-Mapped I/O :
      * Allows software to communicate with hardware devices through specific memory addresses.

   12. ##### Cache Locality :
      * Improves performance by accessing data that is stored close together in memory.

   13. ##### Cache Coherency :
      * Ensures multiple CPU cores or processors maintain a consistent view of shared cached memory.

   14. ##### Memory Barriers (Memory Fences) :
      * Control the ordering of memory operations between threads and CPU cores.

   15. ##### Atomic Operations :
      * Perform indivisible operations on shared variables to support safe concurrent access.

   16. ##### Undefined Behavior (Memory-related) :
      * Occurs when a program performs invalid memory operations, such as use-after-free or out-of-bounds access.

   17. ##### Use-After-Free :
      * Occurs when a program accesses memory after it has been released.

   18. ##### Memory Sanitizers :
      * Tools such as AddressSanitizer (ASan) help detect memory errors during program execution.

   19. ##### Endianness :
      * Defines the byte order used to represent multi-byte data types in memory.

6. ## **Operating system memory :**

   1. ##### Virtual Memory:
      - Provides each process with its own virtual address space, independent of physical memory addresses.
   
   2. ##### Physical Memory:
      - Actual RAM installed in a computer or embedded system.

   3. ##### MMU (Memory Management Unit):
      - Hardware component that translates virtual addresses into physical addresses.

   4. ##### Page Tables:
      - Data structures used by the MMU to map virtual memory addresses to physical memory addresses.

   5. ##### Paging:
      - Memory management technique that divides virtual and physical memory into fixed-size blocks called pages and frames.

   6. ##### Page Fault:
      - Occurs when a process accesses a virtual memory page that is not currently mapped as required or is not present in physical memory.

   7. ##### Memory Mapping:
      - Maps files or device memory into a process's virtual address space.

   8. ##### Shared Memory:
      - Allows multiple processes to access the same memory region for inter-process communication (IPC).

   9. ##### Linux /proc Memory Inspection:
      - Provides virtual files containing process and system memory information.

   10. ##### Demand Paging:
      - Loads memory pages into physical RAM only when they are accessed.

   11. ##### Swap Memory:
      - Uses storage space to hold memory pages moved out of physical RAM.

   12. ##### TLB (Translation Lookaside Buffer):
      - A small, fast cache that stores recently used virtual-to-physical address translations.

   13. ##### Copy-on-Write (COW):
      - Allows processes to share memory pages until one process modifies a page, creating a separate copy.

   14. ##### Memory Protection:
      - Prevents processes from accessing memory regions they are not permitted to access.

   15. ##### Process Address Space:
      - Defines the virtual memory regions available to a process, such as code, data, heap, and stack.
   
   16. ##### Kernel Space and User Space:
      - Separates memory and execution privileges between the operating system kernel and user applications.

   17. ##### Anonymous Memory:
      - Memory that is not directly backed by a file, commonly used for heap and stack allocations.

   18. ##### Memory Overcommit:
      - Allows the OS to allocate more virtual memory than the currently available physical RAM.

   19. ##### Huge Pages:
      - Uses larger-than-normal memory pages to reduce page table overhead and improve memory-management efficiency.

   20. ##### Memory Reclamation:
      - The process of recovering memory pages for reuse when the system needs more memory.
   
   21. ##### Memory Sharing and IPC:
      - Techniques such as POSIX shared memory and memory-mapped files for communication between processes.

   22. ##### OOM Killer:
      - Linux mechanism that terminates selected processes when the system runs critically low on memory.

7. Multithreading and debugging
   * Thread stack
   * Shared memory
   * Data races
   * Object ownership
   * AddressSanitizer
   * Valgrind
   * GDB memory debugging

8. Embedded memory management
   * Static vs dynamic allocation
   * RTOS/QNX memory concepts
   * DMA buffers
   * Cache coherency
   * Memory-mapped I/O
   * Memory pools
   * Real-time memory constraints
   * Memory leak investigation

