// D - Easy

import std.stdio;

void main() {
    string original = "Hello, World!";
    string reversed = "";

    foreach_reverse (character; original) {
        reversed ~= character;
    }

    writeln("Original String: ", original);
    writeln("Reversed String: ", reversed);
}
