#include <stdio.h>
#include <string.h>
#include <unistd.h>

extern size_t ft_strlen(const char *s);
extern ssize_t ft_write(int fd, const void *buf, size_t count);

int main(void) {
    const char *tests[] = {
        "Hello",
        "",
        "Ceci est un test plus long pour l'ASM",
        "42",
        NULL
    };
	char *str = "Hello from syscall!\n";

    for (int i = 0; tests[i] != NULL; i++) {
        size_t real = strlen(tests[i]);
        size_t mine = ft_strlen(tests[i]);
        
        printf("Test [%s] :\n", tests[i]);
        printf("  - Standard: %zu\n", real);
        printf("  - Libasm  : %zu\n", mine);
        
        if (real == mine)
            printf("Succès\n");
        else
            printf("Échec\n");
    }

	ft_write(1, str, ft_strlen(str));
    return 0;
}
