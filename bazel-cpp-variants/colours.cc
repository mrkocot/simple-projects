#include <cstdio>

#if defined(BLUE)
constexpr char colour[] = "blue";
#elif defined(SCARLET)
constexpr char colour[] = "scarlet";
#elif defined(RED)
constexpr char colour[] = "red";
#else
#error Set a colour in the Bazel target
#endif

int main() {
    std::puts(colour);
    return 0;
}
