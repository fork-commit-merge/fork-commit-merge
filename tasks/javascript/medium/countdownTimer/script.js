// JavaScript - Medium

// Create functionality for a countdown timer that counts down from 10 seconds to zero using JavaScript
// JavaScript - Medium

// Create functionality for a countdown timer that counts down from 10 seconds to zero using JavaScript

let timeLeft = 10;

const timerDisplay =
  document.getElementById("timer") ||
  document.getElementById("countdown") ||
  document.querySelector("[data-timer]") ||
  document.querySelector("h2, p, span, div");

function formatTime(seconds) {
  const mins = Math.floor(seconds / 60);
  const secs = seconds % 60;
  return `${String(mins).padStart(2, "0")}:${String(secs).padStart(2, "0")}`;
}

function updateDisplay() {
  if (timerDisplay) {
    timerDisplay.textContent = formatTime(timeLeft);
  }
}

updateDisplay();

const countdownInterval = setInterval(() => {
  if (timeLeft > 0) {
    timeLeft -= 1;
    updateDisplay();
  }

  if (timeLeft === 0) {
    clearInterval(countdownInterval);
    if (timerDisplay) {
      timerDisplay.textContent = "Time's up!";
    }
  }
}, 1000);