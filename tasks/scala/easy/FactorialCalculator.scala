// Scala - Easy

import scala.io.StdIn
import scala.util.Try

object FactorialCalculator {
  def main(args: Array[String]): Unit = {
    // Ask until the user gives a valid non-negative whole number
    val number = readNonNegativeInt()

    // Calculate and show the result
    println(s"Factorial of $number = ${factorial(number)}")
  }

  // Prompts the user and keeps asking until the input is a non-negative integer
  def readNonNegativeInt(): Int = {
    print("Enter a non-negative integer: ")
    val input = StdIn.readLine()

    if (input == null) {
      // No more input available (e.g. end of stream), so stop the program
      println("\nNo input received. Exiting.")
      sys.exit(1)
    }

    Try(input.trim.toInt).toOption match {
      case Some(value) if value >= 0 => value
      case Some(_) =>
        println("Error: negative numbers are not allowed. Please try again.")
        readNonNegativeInt()
      case None =>
        println("Error: please enter a valid whole number. Please try again.")
        readNonNegativeInt()
    }
  }

  // Recursive factorial; BigInt keeps large results exact
  def factorial(n: Int): BigInt = {
    if (n <= 1) BigInt(1)
    else BigInt(n) * factorial(n - 1)
  }
}
