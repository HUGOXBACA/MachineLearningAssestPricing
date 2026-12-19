#include <cstring>

#include "mlap/version.hpp"

int main() {
  return (std::strlen(mlap::kVersion) > 0) ? 0 : 1;
}
