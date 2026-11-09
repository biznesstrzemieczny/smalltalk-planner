Number extend [
    jakoTekst: miejsca [
        | skala calosc reszta |
        skala := 10 raisedTo: miejsca.
        calosc := (self * skala) rounded.
        reszta := calosc \\ skala.
        reszta = 0 ifTrue: [^(calosc // skala) printString].
        reszta := reszta printString.
        [reszta size < miejsca] whileTrue: [reszta := '0' , reszta].
        [reszta last = $0] whileTrue: [reszta := reszta copyFrom: 1 to: reszta size - 1].
        ^(calosc // skala) printString , '.' , reszta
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
