#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_CHARS 256

typedef struct {
    char character;
    int frequency;
    char code[MAX_CHARS];
} Symbol;

void sortSymbols(Symbol symbols[], int n) {
    for (int i = 0; i < n - 1; i++) {
        for (int j = 0; j < n - i - 1; j++) {
            if (symbols[j].frequency < symbols[j + 1].frequency) {
                Symbol temp = symbols[j];
                symbols[j] = symbols[j + 1];
                symbols[j + 1] = temp;
            }
        }
    }
}

void shannonFanoRecursive(Symbol symbols[], int start, int end) {
    if (start >= end)
        return;

    int totalFrequency = 0;
    for (int i = start; i <= end; i++) {
        totalFrequency += symbols[i].frequency;
    }

    int split = start;
    int leftSum = 0;
    while (split < end && leftSum + symbols[split].frequency <= totalFrequency / 2) {
        leftSum += symbols[split].frequency;
        split++;
    }

    for (int i = start; i <= split; i++) {
        strcat(symbols[i].code, "0");
    }

    for (int i = split + 1; i <= end; i++) {
        strcat(symbols[i].code, "1");
    }

    shannonFanoRecursive(symbols, start, split);
    shannonFanoRecursive(symbols, split + 1, end);
}

void calculateFrequencies(const char *filename, Symbol symbols[], int *size) {
    FILE *file = fopen(filename, "r");
    if (!file) {
        fprintf(stderr, "Nie można otworzyć pliku %s\n", filename);
        exit(EXIT_FAILURE);
    }

    int count[MAX_CHARS] = {0};
    char c;
    while ((c = fgetc(file)) != EOF) {
        count[(unsigned char)c]++;
    }

    fclose(file);

    int index = 0;
    for (int i = 0; i < MAX_CHARS; i++) {
        if (count[i] > 0) {
            symbols[index].character = (char)i;
            symbols[index].frequency = count[i];
            symbols[index].code[0] = '\0';
            index++;
        }
    }
    *size = index;
}

void shannonFanoCoding(const char *filename) {
    Symbol symbols[MAX_CHARS];
    int size;

    calculateFrequencies(filename, symbols, &size);
    sortSymbols(symbols, size);

    shannonFanoRecursive(symbols, 0, size - 1);

    for (int i = 0; i < size; i++) {
        printf("%c %s\n", symbols[i].character, symbols[i].code);
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Użycie: %s <nazwa_pliku>\n", argv[0]);
        return EXIT_FAILURE;
    }

    shannonFanoCoding(argv[1]);

    return EXIT_SUCCESS;
}
