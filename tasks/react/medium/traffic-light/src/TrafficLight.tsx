// React.js - Medium 2
import { useEffect, useState } from "react";
import "./App.css";

type Light = "red" | "green" | "yellow";

const durations: Record<Light, number> = {
  red: 4000,
  green: 3000,
  yellow: 1000,
};

const nextLight: Record<Light, Light> = {
  red: "green",
  green: "yellow",
  yellow: "red",
};

export function TrafficLight() {
  const [activeLight, setActiveLight] = useState<Light>("red");

  useEffect(() => {
    const timer = setTimeout(() => {
      setActiveLight(nextLight[activeLight]);
    }, durations[activeLight]);

    return () => clearTimeout(timer);
  }, [activeLight]);

  return (
    <div className="traffic-light">
      <div className={`light red ${activeLight === "red" ? "active" : ""}`} />
      <div
        className={`light yellow ${activeLight === "yellow" ? "active" : ""}`}
      />
      <div
        className={`light green ${activeLight === "green" ? "active" : ""}`}
      />
    </div>
  );
}
