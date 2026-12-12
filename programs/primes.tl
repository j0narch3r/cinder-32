// about: Lists the primes below 400.
include "lib.tl";

const LIMIT = 400;
var composite[400];

func main() {
    var i;
    var j;
    var count = 0;
    for (i = 2; i * i < LIMIT; i++) {
        if (composite[i] == 0) {
            for (j = i * i; j < LIMIT; j += i) composite[j] = 1;
        }
    }
    for (i = 2; i < LIMIT; i++) {
        if (composite[i] == 0) {
            putn(i);
            putc(' ');
            count += 1;
        }
    }
    puts("\n");
    putn(count);
    puts(" primes\n");
    return 0;
}
