PlanerPodrozy extend [
    porownajKoszty [
        trasy isEmpty ifTrue: [^self error: 'Planer nie ma tras'].
        trasy
            keysAndValuesDo: [:i :t |
            | nazwa |
            nazwa := t odcinki
                inject: ''
                into: [:s :o |
                s isEmpty ifTrue: [o class name] ifFalse: [s , '+' , o class name]].
            Transcript showCr: i printString , '. ' , nazwa , ': ' , (t koszt jakoTekst: 2) , ' zł']
    ]

    najtansza [
        trasy isEmpty ifTrue: [^self error: 'Planer nie zawiera tras'].
        ^trasy inject: trasy first into: [:min :t |
            (t koszt < min koszt) ifTrue: [t] ifFalse: [min]]
    ]
]
