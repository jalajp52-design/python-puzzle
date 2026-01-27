#include <stdio.h>
#include <string.h>

//Implementation of String Matching using Rabin-Karp Algorithm.

#define d 256
#define q 101

void search(char pat[], char txt[]) {
    int M = strlen(pat);
    int N = strlen(txt);
    int i, j;
    int p = 0;
    int t = 0;
    int h = 1;

    for (i = 0; i < M - 1; i++) {
        h = (h * d) % q;
    }

    for (i = 0; i < M; i++) {
        p = (p * d + pat[i]) % q;
        t = (t * d + txt[i]) % q;
    }

    for (i = 0; i <= N - M; i++) {
        if (p == t) {
            for (j = 0; j < M; j++) {
                if (txt[i + j] != pat[j]) {
                    break;
                }
            }
            if (j == M) {
                printf("Pattern found at index %d\n", i);
            }
        }
        if (i < N - M) {
            t = (d * (t - txt[i] * h) + txt[i + M]) % q;
            if (t < 0) {
                t = (t + q);
            }
        }
    }
}

int main() {
    char txt[] = "ABABABABACDABABABABA";
    char pat[] = "ABABA";
    search(pat, txt);
    return 0;
}
