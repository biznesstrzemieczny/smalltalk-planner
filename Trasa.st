Object subclass: Trasa [
    | odcinki |

    Trasa class >> z: kolekcja [
        ^self new ustawOdcinki: kolekcja
    ]

    ustawOdcinki: kolekcja [odcinki := kolekcja]
    odcinki [^odcinki]

    + drugi [
        | wynik |
        wynik := odcinki copy.
        (drugi isKindOf: OdcinekPodrozy) ifTrue: [wynik add: drugi. ^Trasa z: wynik].
        (drugi isKindOf: Trasa) ifTrue: [wynik addAll: drugi odcinki. ^Trasa z: wynik].
        ^self error: 'Oczekiwano odcinka lub trasy'
    ]

    dystans [^odcinki inject: 0 into: [:suma :o | suma + o dystans]]
    czas [^odcinki inject: 0 into: [:suma :o | suma + o czas]]
    koszt [^odcinki inject: 0 into: [:suma :o | suma + o koszt]]

    drukuj [
        odcinki keysAndValuesDo: [:i :o | Transcript showCr: i printString , '. ' , o opis].
        Transcript showCr: 'Dystans: ' , (self dystans jakoTekst: 1) , ' km'.
        Transcript showCr: 'Czas: ' , self czas printString , ' min'.
        Transcript showCr: 'Koszt: ' , (self koszt jakoTekst: 2) , ' zł'
    ]
]

OdcinekPodrozy extend [
    + drugi [
        (drugi
                isKindOf: OdcinekPodrozy)
            ifFalse: [^self error: 'Do odcinka mozna dodac tylko odcinek'].
        ^Trasa z: (OrderedCollection with: self with: drugi)
    ]
]
