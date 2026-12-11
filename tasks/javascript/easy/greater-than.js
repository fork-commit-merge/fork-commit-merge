// JavaScript - Easy

// Return a new array with all numbers strictly between 10 and 20.

const array = [2, 5, 8, 10, 12, 15, 19, 20, 25];
const selected = array.filter((number) => number > 10 && number < 20);
console.log(selected);
// output: [12, 15, 19];
