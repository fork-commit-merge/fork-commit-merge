// React/Vite - Easy
import "./index.css";

function App() {
  return (
    <div className="center">
      <div className="card" style={{ border: "1px solid #ddd", borderRadius: "8px", padding: "16px", maxWidth: "320px", textAlign: "center" }}>
        <img
          src="https://picsum.photos/300/200"
          alt="Random"
          style={{ width: "100%", borderRadius: "4px" }}
        />
        <h2>Random Card Image</h2>
        <p>A simple React card component displaying a random image.</p>
      </div>
    </div>
  );
}

export default App;
