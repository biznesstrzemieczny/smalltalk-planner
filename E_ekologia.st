OdcinekPodrozy extend [
    wspolczynnikEmisji [^self subclassResponsibility]

    emisjaCO2 [
        ^(self dystans * self wspolczynnikEmisji) rounded
    ]
]

Pieszo extend [wspolczynnikEmisji [^0]]
Rower extend [wspolczynnikEmisji [^0]]
Autobus extend [wspolczynnikEmisji [^70]]
Samochod extend [wspolczynnikEmisji [^150]]

Trasa extend [
    emisjaCO2 [^odcinki inject: 0 into: [:suma :o | suma + o emisjaCO2]]

    drukujEmisje [
        odcinki
            keysAndValuesDo: [:i :o |
            Transcript
                showCr: i printString , '. ' , o class name , ': ' , o emisjaCO2 printString , ' g CO2'].
        Transcript showCr: 'Emisja: ' , self emisjaCO2 printString , ' g CO2'
    ]
]

PlanerPodrozy extend [
    porownajEmisje [
        trasy isEmpty ifTrue: [^self error: 'Planer nie ma tras'].
        trasy
            keysAndValuesDo: [:i :t |
            | nazwa |
            nazwa := t odcinki
                inject: ''
                into: [:s :o |
                s isEmpty ifTrue: [o class name] ifFalse: [s , '+' , o class name]].
            Transcript
                showCr: i printString , '. ' , nazwa , ': ' , t emisjaCO2 printString , ' g CO2']
    ]

    najbardziejEkologiczna [
        trasy isEmpty ifTrue: [^self error: 'Planer nie ma tras'].
        ^trasy
            inject: trasy first
            into: [:najlepsza :t |
            t emisjaCO2 < najlepsza emisjaCO2 ifTrue: [t] ifFalse: [najlepsza]]
    ]
]
