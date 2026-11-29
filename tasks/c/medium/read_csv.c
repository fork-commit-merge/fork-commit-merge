// C - Medium

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_LINE 1024
#define MAX_FIELDS 32

static void strip_newline(char *line) {
    line[strcspn(line, "\r\n")] = '\0';
}

int main() {
    FILE *file = fopen("data.csv", "r");
    if (file == NULL) {
        perror("Error opening data.csv");
        return EXIT_FAILURE;
    }

    char line[MAX_LINE];
    char header_line[MAX_LINE];
    char *headers[MAX_FIELDS];
    int header_count = 0;

    if (fgets(header_line, sizeof(header_line), file) == NULL) {
        fprintf(stderr, "data.csv is empty\n");
        fclose(file);
        return EXIT_FAILURE;
    }

    strip_newline(header_line);
    printf("Header: %s\n", header_line);

    char *token = strtok(header_line, ",");
    while (token != NULL && header_count < MAX_FIELDS) {
        headers[header_count++] = token;
        token = strtok(NULL, ",");
    }

    while (fgets(line, sizeof(line), file) != NULL) {
        strip_newline(line);
        if (line[0] == '\0') {
            continue;
        }

        printf("\nReading line: %s\n", line);

        int field = 0;
        token = strtok(line, ",");
        while (token != NULL) {
            const char *label = field < header_count ? headers[field] : "Field";
            printf("%s: %s\n", label, token);
            field++;
            token = strtok(NULL, ",");
        }
    }

    fclose(file);
    return EXIT_SUCCESS;
}
