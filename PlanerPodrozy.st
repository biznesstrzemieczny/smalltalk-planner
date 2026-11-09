Object subclass: PlanerPodrozy [
    | trasy |

    PlanerPodrozy class >> new [
        ^super new ustawTrasy: OrderedCollection new
    ]

    ustawTrasy: kolekcja [ trasy := kolekcja ]
    trasy [ ^trasy ]

    dodaj: trasa [
        (trasa isKindOf: Trasa)
            ifFalse: [^self error: 'Do planera mozna dodac tylko trase'].
        trasy add: trasa
    ]
]
