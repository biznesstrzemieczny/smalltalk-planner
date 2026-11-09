Autobus extend [
    opoznienie: minuty [
        ((minuty
                    isKindOf: Integer)
                and: [minuty >= 0])
            ifFalse: [^self error: 'Opoznienie musi byc liczba calkowita >= 0'].
        opoznienie := minuty
    ]
]

Samochod extend [
    opoznienie: minuty [
        ((minuty
                    isKindOf: Integer)
                and: [minuty >= 0])
            ifFalse: [^self error: 'Opoznienie musi byc liczba calkowita >= 0'].
        opoznienie := minuty
    ]
]
