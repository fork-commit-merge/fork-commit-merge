// JavaScript - Medium

// Create functionality for a countdown timer that counts down from 10 seconds to zero using JavaScript

const timerElement = document.getElementById("timer");
let secondsLeft = 10;

function formatTime(totalSeconds) {
    const minutes = String(Math.floor(totalSeconds / 60)).padStart(2, "0");
    const seconds = String(totalSeconds % 60).padStart(2, "0");
    return `${minutes}:${seconds}`;
}

timerElement.textContent = formatTime(secondsLeft);

const intervalId = setInterval(() => {
    secondsLeft--;

    if (secondsLeft <= 0) {
        clearInterval(intervalId);
        timerElement.textContent = "Time's up!";
        return;
    }

    timerElement.textContent = formatTime(secondsLeft);
}, 1000);
