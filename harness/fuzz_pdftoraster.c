#include <unistd.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;

    char *bin = getenv("TARGET_BIN");
    if (!bin) return 1;

    execl(bin,
          "pdftoraster",
          "1", "sam", "test", "1", "",
          argv[1],
          NULL);

    return 0;
}
