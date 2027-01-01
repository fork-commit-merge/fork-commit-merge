import { createResource, Switch, Match } from "solid-js";
import styles from "./App.module.css";

function App() {
  const API_URL = "https://api.adviceslip.com/advice";

  const fetchQuote = async () => {
    const response = await fetch(API_URL, { cache: "no-store" });
    if (!response.ok) {
      throw new Error("Failed to fetch the quote.");
    }
    const data = await response.json();
    return data.slip.advice;
  };

  const [quote, { refetch }] = createResource(fetchQuote);

  return (
    <main class={styles.quoteContainer}>
      <Switch>
        <Match when={quote.loading}>
          <p class={styles.loadingText}>Fetching quote...</p>
        </Match>
        <Match when={quote.error}>
          <p class={styles.errorText}>Failed to fetch the quote.</p>
        </Match>
        <Match when={quote()}>
          <p class={styles.quotes}>{quote()}</p>
        </Match>
      </Switch>

      <button onClick={() => refetch()} class={styles.newQuoteButton}>
        new quote
      </button>
    </main>
  );
}

export default App;
