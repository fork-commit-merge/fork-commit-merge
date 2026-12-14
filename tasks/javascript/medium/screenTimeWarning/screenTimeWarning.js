/**
 * screenTimeWarning.js
 * Create a small JavaScript function called startScreenTimeWarning to track how long a user spends on a webpage.
 * After a set time limit, it should display a friendly reminder in console to take a break.
 *
 * Author: v-hasini (GitHub)
 * Date: November 2025
 */

function startScreenTimeWarning(limitMinutes = 30) {
    return setTimeout(() => {
        console.log("Time for a short break! Step away from the screen for a moment.");
    }, limitMinutes * 60 * 1000);
}

// Example usage
startScreenTimeWarning(10);
