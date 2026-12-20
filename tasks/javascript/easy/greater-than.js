// JavaScript - Easy

// TODO: return a new array with all numbers greater than 10 but less than 20;

const array = [2, 5, 8, 10, 12, 15, 19, 20, 25];
// output: [12, 15, 19];

function greaterThan() {
  let newArray = [];
  for (let i = 0; i < array.length; i++) {
    if (array[i] > 10 && array[i] < 20) {
      newArray.push(array[i]);
    }
  }
  return newArray;
}
result = greaterThan();
console.log(result);
