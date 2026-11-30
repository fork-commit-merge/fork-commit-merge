/**
 * screenTimeWarning.js
 * Create a small JavaScript function called startScreenTimeWarning to track how long a user spends on a webpage.
 * After a set time limit, it should display a friendly reminder in console to take a break.
 *
 * Author: v-hasini (GitHub)
 * Date: November 2025
 */

function startScreenTimeWarning(limitMinutes = 30) {
    const limitMs = limitMinutes * 60 * 1000;
    setTimeout(() => {
        console.log(`Take a break! You have been on this page for ${limitMinutes} minutes.`);
    }, limitMs);
}

// Example usage
startScreenTimeWarning(10);
