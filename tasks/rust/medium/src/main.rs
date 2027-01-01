// Rust - Medium

use std::io::{self, Write};

// Converts Fahrenheit to Celsius.
fn fahrenheit_to_celsius(fahrenheit: f64) -> f64 {
    (fahrenheit - 32.0) * 5.0 / 9.0
}

// Converts Celsius to Fahrenheit.
fn celsius_to_fahrenheit(celsius: f64) -> f64 {
    celsius * 9.0 / 5.0 + 32.0
}

fn main() {
    print!("Enter the temperature value: ");
    io::stdout().flush().unwrap();

    let mut value_input = String::new();
    if io::stdin().read_line(&mut value_input).is_err() {
        println!("Could not read the temperature value.");
        return;
    }

    let temperature: f64 = match value_input.trim().parse() {
        Ok(value) => value,
        Err(_) => {
            println!("Please enter a valid number.");
            return;
        }
    };

    print!("Enter the current unit (F for Fahrenheit, C for Celsius): ");
    io::stdout().flush().unwrap();

    let mut unit_input = String::new();
    if io::stdin().read_line(&mut unit_input).is_err() {
        println!("Could not read the unit.");
        return;
    }

    match unit_input.trim().to_uppercase().as_str() {
        "F" | "FAHRENHEIT" => {
            let converted = fahrenheit_to_celsius(temperature);
            println!("{:.2} Fahrenheit is {:.2} Celsius.", temperature, converted);
        }
        "C" | "CELSIUS" => {
            let converted = celsius_to_fahrenheit(temperature);
            println!("{:.2} Celsius is {:.2} Fahrenheit.", temperature, converted);
        }
        _ => println!("Please enter F for Fahrenheit or C for Celsius."),
    }
}
