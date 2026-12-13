
" Smalltalk - Easy "

Object subclass: Factorial [
    Factorial class >> calculate: number [
        | result |

        number < 0 ifTrue: [
            self error: 'Factorial is not defined for negative numbers.'
        ].

        result := 1.

        1 to: number do: [:i |
            result := result * i.
        ].

        ^result
    ]
]

| number result |

number := stdin nextLine asInteger.

number < 0
    ifTrue: [
        Transcript show: 'Factorial is not defined for negative numbers.'; cr.
    ]
    ifFalse: [
        result := Factorial calculate: number.

        Transcript
            show: 'Factorial of ';
            show: number printString;
            show: ': ';
            show: result printString;
            cr.
    ].
