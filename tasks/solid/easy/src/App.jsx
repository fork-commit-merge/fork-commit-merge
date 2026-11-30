import { createSignal } from "solid-js";
import styles from "./App.module.css";

function App() {
  const [count, setCount] = createSignal(0);

  return (
    <div class={styles.App}>
      <header class={styles.header}>
        <h1>Solid.js Counter</h1>
        <p>Current count: {count()}</p>
        <div style={{ display: "flex", gap: "10px", "justify-content": "center" }}>
          <button onClick={() => setCount(count() + 1)}>Increment</button>
          <button onClick={() => setCount(count() - 1)}>Decrement</button>
          <button onClick={() => setCount(0)}>Reset</button>
        </div>
      </header>
    </div>
  );
}

export default App;
