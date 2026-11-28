#include <chrono>
#include <cstdint>
#include <iomanip>
#include <iostream>

int main()
{
    constexpr std::int64_t blockSize = 1'000'000'000'000;
    std::int64_t remainder = 0;
    std::int64_t completed = 0;

    const auto start = std::chrono::steady_clock::now();
    for (std::int64_t index = 1; index <= 100'000'000; ++index) {
        remainder += index;
        if (remainder >= blockSize) {
            remainder -= blockSize;
            completed += blockSize;
        }
    }
    const auto finish = std::chrono::steady_clock::now();
    const std::chrono::duration<double> elapsed = finish - start;

    std::cout << "==========================\nC++ - g++\n"
              << completed + remainder << '\n'
              << std::fixed << std::setprecision(9) << elapsed.count() << '\n';
}
