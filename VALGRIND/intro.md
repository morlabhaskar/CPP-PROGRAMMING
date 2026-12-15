# Installation :
`wsl --install -d Ubuntu`
`uname -a`
`sudo apt update`
`sudo apt install build-essential valgrind -y`

Create a practice directory :
`mkdir valgrind_practice`
`cd valgrind_practice`

Create file :
`nano file.cpp`

compile :
`g++ -g -O0 file.cpp -o file`

Run Valgrind :
`valgrind --leak-check=full --show-leak-kinds=all ./memory_leak`

A. Memcheck – Memory debugging :
1. Memory leak detection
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

    B. Massif – Heap profiling
16. Heap memory consumption
17. Peak heap usage
18. Heap allocation profiling
19. Memory usage over time

    C. Callgrind – Performance profiling
20. Function call profiling
21. Instruction execution analysis
22. Function call relationships
23. Identifying performance bottlenecks

    D. Helgrind – Thread debugging
24. Data race detection
25. Mutex misuse
26. Lock-order problems
27. Thread synchronization issues

    E. DRD – Data race detection
28. Data race detection
29. Thread synchronization analysis
30. Mutex and condition variable problems

    F. Additional Valgrind capabilities
31. Error exit codes
32. Suppression files
33. XML reports
34. Tracking file descriptors
35. Custom memory pool support
