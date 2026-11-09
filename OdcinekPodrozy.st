Number extend [
    jakoTekst: miejsca [
        | skala wynik |
        skala := 10 raisedTo: miejsca.
        wynik := (self * skala) rounded / skala.
        ^wynik isInteger
        ifTrue: [wynik printString]
        ifFalse: [wynik asFloat printString]
    ]
]

Object subclass: OdcinekPodrozy [
    | poczatek koniec dystans opoznienie |

    OdcinekPodrozy class >> punkty [
        ^#('Oliwa' 'Zabianka' 'Zaspa' 'Wrzeszcz' 'Gdansk Glowny')
    ]

    OdcinekPodrozy class >> od: aPoczatek do: aKoniec dystans: km [
        (km isKindOf: Number)
        ifFalse: [^self error: 'Dystans musi byc liczba'].
        km <= 0
        ifTrue: [^self error: 'Dystans musi byc wiekszy od zera'].
        (self punkty
                includes: aPoczatek)
            ifFalse: [^self error: 'Nieznany punkt: ' , aPoczatek printString].
        (self punkty
                includes: aKoniec)
            ifFalse: [^self error: 'Nieznany punkt: ' , aKoniec printString].
        aPoczatek = aKoniec
        ifTrue: [^self error: 'Poczatek i koniec sa takie same'].
        ^self new ustawPoczatek: aPoczatek koniec: aKoniec dystans: km
    ]

    ustawPoczatek: aPoczatek koniec: aKoniec dystans: km [
        poczatek := aPoczatek.
        koniec := aKoniec.
        dystans := km.
        opoznienie := 0
    ]

    poczatek [^poczatek] "gettery"
    koniec [^koniec]
    dystans [^dystans]

    predkosc [^self subclassResponsibility]
    koszt [^self subclassResponsibility]

    czas [
        ^(dystans * 60 / self predkosc) ceiling + opoznienie
    ]

    opis [
        ^self class name , ': ' , poczatek , ' -> ' , koniec ,
        ' | ' , (dystans jakoTekst: 1) , ' km' ,
        ' | ' , self czas printString , ' min' ,
        ' | ' , (self koszt jakoTekst: 2) , ' zł'
    ]
]
