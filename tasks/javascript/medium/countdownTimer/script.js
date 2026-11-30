// JavaScript - Medium

// Create functionality for a countdown timer that counts down from 10 seconds to zero using JavaScript

let timeLeft = 10;
const timerElement = document.getElementById("timer");

const countdown = setInterval(() => {
    timeLeft--;
    if (timeLeft > 0) {
        timerElement.textContent = `00:${timeLeft < 10 ? "0" : ""}${timeLeft}`;
    } else {
        clearInterval(countdown);
        timerElement.textContent = "Time's up!";
    }
}, 1000);
