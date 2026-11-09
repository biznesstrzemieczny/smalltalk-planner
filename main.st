FileStream fileIn: 'OdcinekPodrozy.st'.
FileStream fileIn: 'Pieszo.st'.
FileStream fileIn: 'Rower.st'.
FileStream fileIn: 'Autobus.st'.
FileStream fileIn: 'Samochod.st'.
FileStream fileIn: 'Trasa.st'.
FileStream fileIn: 'A_opoznienia.st'.
FileStream fileIn: 'PlanerPodrozy.st'.
FileStream fileIn: 'D_najtansza.st'.
FileStream fileIn: 'E_ekologia.st'.

Transcript showCr: 'Wczytano klasy GoSmall'.

| pieszo autobus rower samochod trasa1 trasa2 trasa3 blad planer trasaA trasaB trasaC planerD |
blad := [:kod | kod on: Error do: [:e | Transcript showCr: 'BLAD: ' , e messageText displayString]].

Transcript showCr: '===== M1: odcinki ====='.
pieszo := Pieszo od: 'Oliwa' do: 'Zabianka' dystans: 1.5.
autobus := Autobus od: 'Zabianka' do: 'Zaspa' dystans: 2.5.
rower := Rower od: 'Zaspa' do: 'Wrzeszcz' dystans: 2.
samochod := Samochod od: 'Wrzeszcz' do: 'Gdansk Glowny' dystans: 3.5.
Transcript showCr: pieszo opis.
Transcript showCr: autobus opis.
Transcript showCr: rower opis.
Transcript showCr: samochod opis.
(Array
        with: pieszo
        with: autobus
        with: rower
        with: samochod)
    do: [:o | Transcript showCr: o class name , ': ' , o emisjaCO2 printString , ' g CO2'].
blad value: [Pieszo od: 'Oliwa' do: 'Zaspa' dystans: - 1].
blad value: [Pieszo od: 'Oliwa' do: 'Zaspa' dystans: 'trzy'].
blad value: [Pieszo od: 'Oliwa' do: 'Oliwa' dystans: 1].
blad value: [Pieszo od: 'Sopot' do: 'Oliwa' dystans: 1].

Transcript showCr: '===== M2: operator + ====='.
trasa1 := pieszo + autobus.
trasa2 := rower + samochod.
trasa3 := trasa1 + trasa2.
Transcript showCr: 'trasa1 (odcinek + odcinek): ' , trasa1 odcinki size printString , ' odcinki'.
Transcript showCr: 'trasa1 + rower: ' , (trasa1 + rower) odcinki size printString , ' odcinki'.
Transcript showCr: 'trasa1 + trasa2: ' , trasa3 odcinki size printString , ' odcinki'.
Transcript showCr: 'trasa1 po wszystkim: ' , trasa1 odcinki size printString , ' odcinki'.
blad value: [trasa3 + 'taki sobie tekst'].
blad value: [pieszo + trasa1].

Transcript showCr: '===== M3: trasa ====='.
trasa3 drukuj.
trasa3 drukujEmisje.
planer := PlanerPodrozy new.
planer
    dodaj: trasa1;
    dodaj: trasa2;
    dodaj: trasa3.
planer porownajEmisje.
Transcript showCr: 'Najbardziej ekologiczna:'.
planer najbardziejEkologiczna drukuj.
blad value: [PlanerPodrozy new najbardziejEkologiczna].

Transcript showCr: '===== A: opoznienia ====='.
autobus opoznienie: 10.
trasa3 drukuj.
blad value: [pieszo opoznienie: 5].
blad value: [autobus opoznienie: - 3].

Transcript showCr: '===== D: najtansza trasa ====='.
trasaA := (Samochod od: 'Oliwa' do: 'Wrzeszcz' dystans: 6) + (Pieszo od: 'Wrzeszcz' do: 'Gdansk Glowny' dystans: 3.5).
trasaB := (Pieszo od: 'Oliwa' do: 'Zabianka' dystans: 1.5) + (Autobus od: 'Zabianka' do: 'Gdansk Glowny' dystans: 8).
trasaC := (Rower od: 'Oliwa' do: 'Wrzeszcz' dystans: 6) + (Autobus od: 'Wrzeszcz' do: 'Gdansk Glowny' dystans: 3.5).
planerD := PlanerPodrozy new.
planerD
    dodaj: trasaA;
    dodaj: trasaB;
    dodaj: trasaC.
planerD porownajKoszty.
Transcript showCr: 'Najtansza:'.
planerD najtansza drukuj.
blad value: [PlanerPodrozy new najtansza].
