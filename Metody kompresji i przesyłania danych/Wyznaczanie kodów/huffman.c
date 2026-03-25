#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_CHARS 256

// Struktura węzła drzewa Huffmana
typedef struct Node {
    char character;
    int frequency;
    struct Node *left, *right;
} Node;

// Struktura pomocnicza dla kolejki priorytetowej
typedef struct MinHeap {
    int size;
    int capacity;
    Node** array;
} MinHeap;

// Tworzenie nowego węzła
typedef struct Code {
    char character;
    char *code;
} Code;

Node* createNode(char character, int frequency) {
    Node* node = (Node*)malloc(sizeof(Node));
    node->character = character;
    node->frequency = frequency;
    node->left = node->right = NULL;
    return node;
}

// Tworzenie kopca minimalnego
MinHeap* createMinHeap(int capacity) {
    MinHeap* minHeap = (MinHeap*)malloc(sizeof(MinHeap));
    minHeap->size = 0;
    minHeap->capacity = capacity;
    minHeap->array = (Node**)malloc(capacity * sizeof(Node*));
    return minHeap;
}

void swapNodes(Node** a, Node** b) {
    Node* t = *a;
    *a = *b;
    *b = t;
}

void heapify(MinHeap* minHeap, int idx) {
    int smallest = idx;
    int left = 2 * idx + 1;
    int right = 2 * idx + 2;

    if (left < minHeap->size && minHeap->array[left]->frequency < minHeap->array[smallest]->frequency)
        smallest = left;

    if (right < minHeap->size && minHeap->array[right]->frequency < minHeap->array[smallest]->frequency)
        smallest = right;

    if (smallest != idx) {
        swapNodes(&minHeap->array[smallest], &minHeap->array[idx]);
        heapify(minHeap, smallest);
    }
}

Node* extractMin(MinHeap* minHeap) {
    Node* temp = minHeap->array[0];
    minHeap->array[0] = minHeap->array[minHeap->size - 1];
    minHeap->size--;
    heapify(minHeap, 0);
    return temp;
}

void insertMinHeap(MinHeap* minHeap, Node* node) {
    minHeap->size++;
    int i = minHeap->size - 1;

    while (i && node->frequency < minHeap->array[(i - 1) / 2]->frequency) {
        minHeap->array[i] = minHeap->array[(i - 1) / 2];
        i = (i - 1) / 2;
    }

    minHeap->array[i] = node;
}

MinHeap* buildMinHeap(char data[], int freq[], int size) {
    MinHeap* minHeap = createMinHeap(size);

    for (int i = 0; i < size; i++)
        minHeap->array[i] = createNode(data[i], freq[i]);

    minHeap->size = size;
    for (int i = (minHeap->size - 1) / 2; i >= 0; i--)
        heapify(minHeap, i);

    return minHeap;
}

Node* buildHuffmanTree(char data[], int freq[], int size) {
    Node *left, *right, *top;
    MinHeap* minHeap = buildMinHeap(data, freq, size);

    while (minHeap->size != 1) {
        left = extractMin(minHeap);
        right = extractMin(minHeap);

        top = createNode('$', left->frequency + right->frequency);
        top->left = left;
        top->right = right;

        insertMinHeap(minHeap, top);
    }

    return extractMin(minHeap);
}

void printCodes(Node* root, char* code, int top, Code codes[], int* index) {
    if (root->left) {
        code[top] = '0';
        printCodes(root->left, code, top + 1, codes, index);
    }

    if (root->right) {
        code[top] = '1';
        printCodes(root->right, code, top + 1, codes, index);
    }

    if (!(root->left || root->right)) {
        code[top] = '\0';
        codes[*index].character = root->character;
        codes[*index].code = strdup(code);
        (*index)++;
    }
}

void calculateFrequencies(const char* filename, char* data, int* freq, int* size) {
    FILE* file = fopen(filename, "r");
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
            data[index] = (char)i;
            freq[index] = count[i];
            index++;
        }
    }
    *size = index;
}

void huffmanCoding(const char* filename) {
    char data[MAX_CHARS];
    int freq[MAX_CHARS];
    int size;

    calculateFrequencies(filename, data, freq, &size);

    Node* root = buildHuffmanTree(data, freq, size);

    char code[MAX_CHARS];
    Code codes[MAX_CHARS];
    int index = 0;

    printCodes(root, code, 0, codes, &index);

    for (int i = 0; i < index; i++) {
        printf("%c %s\n", codes[i].character, codes[i].code);
        free(codes[i].code);
    }
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Użycie: %s <nazwa_pliku>\n", argv[0]);
        return EXIT_FAILURE;
    }

    huffmanCoding(argv[1]);

    return EXIT_SUCCESS;
}
