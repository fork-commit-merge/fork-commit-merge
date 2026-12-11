// JavaScript - Medium

function startScreenTimeWarning(timeLimitInSeconds = 5) {
  console.log(`Screen time tracking started. Limit: ${timeLimitInSeconds} seconds.`);

  setTimeout(() => {
    console.log("Reminder: You've been on the screen for a while. Please take a short break!");
  }, timeLimitInSeconds * 1000);
}

startScreenTimeWarning(5);