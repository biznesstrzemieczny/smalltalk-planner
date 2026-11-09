PlanerPodrozy extend [
    najtansza [
        trasy isEmpty ifTrue: [^self error: 'Planer nie zawiera tras'].
        ^trasy inject: trasy first into: [:min :t |
            (t koszt < min koszt) ifTrue: [t] ifFalse: [min]]
    ]
]
