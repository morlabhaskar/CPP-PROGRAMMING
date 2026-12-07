#include <iostream>
#include <mutex>

int main()
{
    std::mutex mtx;

    std::lock_guard<std::mutex> lock(mtx);

    std::cout << "Mutex is working!" << std::endl;

    return 0;
}