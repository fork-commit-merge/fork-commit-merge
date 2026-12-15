// Scala - Easy

import scala.annotation.tailrec
import scala.io.StdIn

object FactorialCalculator {

  def main(args: Array[String]): Unit = {
    var continueInput = true

    // Keep asking until the user enters a valid non-negative integer.
    while (continueInput) {
      print("Enter a non-negative integer: ")

      val input = StdIn.readLine()

      if (input == null) {
        println("No input received. Exiting.")
        continueInput = false
      } else {
        try {
          val number = input.trim.toInt

          if (number < 0) {
            println("Error: Please enter a non-negative integer.")
          } else {
            val result = factorial(number)
            println(s"Factorial of $number = $result")
            continueInput = false
          }
        } catch {
          case _: NumberFormatException =>
            println("Error: Invalid input. Please enter a valid integer.")
        }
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
