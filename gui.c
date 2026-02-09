#include <windows.h>
#include <stdio.h>

int main() {
    FILE *f = fopen("salida.txt", "r");
    char buffer[4096] = "";

    if (f) {
        fread(buffer, 1, sizeof(buffer)-1, f);
        fclose(f);
    }

    MessageBox(
        NULL,
        buffer,
        "Resultado del Analizador Léxico",
        MB_OK | MB_ICONINFORMATION
    );

    return 0;
}
