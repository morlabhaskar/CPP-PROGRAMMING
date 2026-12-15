#  Memcheck – Memory debugging :

## 1. Memory leak detection
    * A memory leak happens when dynamically allocated memory is not released after it is no longer needed.

#### Code :

```cpp
#include <iostream>
int main()
{
    int* ptr = new int(100);
    std::cout << "Value: " << *ptr << std::endl;
    // Missing delete ptr;
    return 0;
}
```

#### Compile :

```bash
g++ -g -O0 mem_leak_detect.cpp -o mem_leak_detect
```

#### Valgrind Execution :

```bash
valgrind --leak-check=full ./mem_leak_detect
```

#### Valgrind Output :

```text
==907== Memcheck, a memory error detector
==907== Copyright (C) 2002-2024, and GNU GPL'd, by Julian Seward et al.
==907== Using Valgrind-3.26.0 and LibVEX; rerun with -h for copyright info
==907== Command: ./mem_leak_detect
==907==
Value: 100
==907==
==907== HEAP SUMMARY:
==907==     in use at exit: 4 bytes in 1 blocks
==907==   total heap usage: 3 allocs, 2 frees, 74,756 bytes allocated
==907==
==907== 4 bytes in 1 blocks are definitely lost in loss record 1 of 1
==907==    at 0x4850FD3: operator new(unsigned long) (vg_replace_malloc.c:488)
==907==    by 0x40011DE: main (mem_leak_detect.cpp:6)
==907==
==907== LEAK SUMMARY:
==907==    definitely lost: 4 bytes in 1 blocks
==907==    indirectly lost: 0 bytes in 0 blocks
==907==      possibly lost: 0 bytes in 0 blocks
==907==    still reachable: 0 bytes in 0 blocks
==907==         suppressed: 0 bytes in 0 blocks
==907==
==907== For lists of detected and suppressed errors, rerun with: -s
==907== ERROR SUMMARY: 1 errors from 1 contexts (suppressed: 0 from 0)
```

### Fix the memory leak :

#### Code :

```cpp
#include <iostream>

int main()
{
    int* ptr = new int(100);

    std::cout << "Value: " << *ptr << std::endl;

    delete ptr;
    ptr = nullptr;

    return 0;
}
```


2. Definitely lost memory
3. Indirectly lost memory
4. Possibly lost memory
5. Still reachable memory
6. Invalid read
7. Invalid write
8. Use after free
9. Double free
10. Mismatched allocation and deallocation
11. Uninitialized memory usage
12. Conditional jump using uninitialized values
13. Buffer overflow and underflow
14. Stack memory errors
15. Memory leak origins and allocation stack traces