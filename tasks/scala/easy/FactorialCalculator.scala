// Scala - Easy

import scala.annotation.tailrec
import scala.io.StdIn

object FactorialCalculator {

  def main(args: Array[String]): Unit = {
    var validInput = false

    // Keep prompting until a valid non-negative integer is entered.
    while (!validInput) {
      print("Enter a non-negative integer: ")

      val input = StdIn.readLine()

      if (input == null) {
        println("No input received. Exiting.")
        return
      }

      try {
        val number = input.trim.toInt

        if (number < 0) {
          println("Error: Please enter a non-negative integer.")
        } else {
          val result = factorial(number)
          println(s"Factorial of $number = $result")
          validInput = true
        }
      } catch {
        case _: NumberFormatException =>
          println("Error: Invalid input. Please enter a valid integer.")
      }
    }
  }

  // Calculate factorial recursively using BigInt.
  def factorial(n: Int): BigInt = {
    require(n >= 0, "Factorial is not defined for negative numbers.")

    @tailrec
    def calculate(current: Int, result: BigInt): BigInt = {
      if (current <= 1) {
        result
      } else {
        calculate(current - 1, result * current)
      }
    }

    calculate(n, BigInt(1))
  }
}
