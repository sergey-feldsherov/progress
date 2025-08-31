#include <chrono>
#include <thread>

#include "progressbar.hpp"

int main() {
    using namespace std::chrono_literals;
    constexpr int max = 57;

    ProgressBar bar;

    bar.setMax(max);
    bar.start();
    for (int i = 0; i < max; ++i) {
        std::this_thread::sleep_for(150ms);
        bar.tick();
    }
    bar.finish();

    return 0;
}
