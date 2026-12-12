// about: Prints a greeting and counts.
include "lib.tl";

func main() {
    var i;
    color(YELLOW, BLACK);
    puts("Hello from Tally on CINDER-32.\n");
    color(WHITE, BLACK);
    for (i = 1; i <= 5; i++) {
        putn(i);
        puts(" squared is ");
        putn(i * i);
        putc('\n');
    }
    tone(660, 120);
    return 0;
}
