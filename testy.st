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

| sprawdz zglasza zaliczone p a r s t1 t2 t3 planer pa ab sa ta trasaA trasaB trasaC trasaB2 tylkoPieszo tanszy remis |
zaliczone := OrderedCollection new.
sprawdz := [:warunek :opis |
    warunek ifFalse: [Error signal: 'Test nie przeszedl: ' , opis].
    zaliczone add: opis.
    Transcript showCr: 'OK: ' , opis].
zglasza := [:kod | [kod value. false] on: Error do: [:e | e return: true]].

Transcript showCr: '===== TESTY M1: odcinki ====='.
p := Pieszo od: 'Oliwa' do: 'Zabianka' dystans: 1.5.
a := Autobus od: 'Zabianka' do: 'Zaspa' dystans: 2.5.
r := Rower od: 'Zaspa' do: 'Wrzeszcz' dystans: 2.
s := Samochod od: 'Wrzeszcz' do: 'Gdansk Glowny' dystans: 3.5.
sprawdz
    value: (r poczatek = 'Zaspa' and: [r koniec = 'Wrzeszcz' and: [r dystans = 2]])
    value: 'odcinek pamieta poczatek, koniec i dystans'.
sprawdz value: (p czas = 23) value: 'Pieszo 1.5 km przy 4 km/h = 23 min'.
sprawdz value: (a czas = 7) value: 'Autobus 2.5 km przy 30 km/h = 5 min + 2 = 7 min'.
sprawdz value: (r czas = 9) value: 'Rower 2 km przy 15 km/h = 8 min + 1 = 9 min'.
sprawdz value: (s czas = 9) value: 'Samochod 3.5 km przy 40 km/h = 6 min + 3 = 9 min'.
sprawdz value: (p koszt = 0) value: 'Pieszo kosztuje 0 zl'.
sprawdz value: ((a koszt * 100) rounded = 480) value: 'Autobus kosztuje 4.80 zl'.
sprawdz value: ((r koszt * 100) rounded = 180) value: 'Rower 9 min x 0.20 zl = 1.80 zl'.
sprawdz
    value: ((s koszt * 100) rounded = 139)
    value: 'Samochod 3.5 km x 6.5 l/100 km x 6.12 zl = 1.39 zl'.
sprawdz value: (r opis = 'Rower: Zaspa -> Wrzeszcz | 2 km | 9 min | 1.8 zł') value: 'opis odcinka'.
sprawdz
    value: (((Array
                with: (Pieszo od: 'Oliwa' do: 'Wrzeszcz' dystans: 6)
                with: (Rower od: 'Oliwa' do: 'Wrzeszcz' dystans: 6)
                with: (Autobus od: 'Oliwa' do: 'Wrzeszcz' dystans: 6)
                with: (Samochod od: 'Oliwa' do: 'Wrzeszcz' dystans: 6))
            collect: [:o | o czas]) = #(90 25 14 12))
    value: 'polimorfizm: ten sam dystans, inny czas dla kazdej klasy'.
sprawdz
    value: (zglasza value: [Pieszo od: 'Oliwa' do: 'Zaspa' dystans: - 1])
    value: 'ujemny dystans -> blad'.
sprawdz
    value: (zglasza value: [Pieszo od: 'Oliwa' do: 'Zaspa' dystans: 0])
    value: 'zerowy dystans -> blad'.
sprawdz
    value: (zglasza value: [Pieszo od: 'Oliwa' do: 'Zaspa' dystans: 'trzy'])
    value: 'dystans nie jest liczba -> blad'.
sprawdz
    value: (zglasza value: [Pieszo od: 'Oliwa' do: 'Oliwa' dystans: 1])
    value: 'ten sam poczatek i koniec -> blad'.
sprawdz
    value: (zglasza value: [Pieszo od: 'Sopot' do: 'Oliwa' dystans: 1])
    value: 'punkt spoza listy -> blad'.

Transcript showCr: '===== TESTY M2: operator + ====='.
t1 := p + a.
t2 := r + s.
t3 := t1 + t2.
sprawdz value: (t1 isKindOf: Trasa) value: 'odcinek + odcinek daje Trase'.
sprawdz
    value: (t1 odcinki asArray = (Array with: p with: a))
    value: 'odcinek + odcinek zachowuje kolejnosc'.
sprawdz
    value: ((t1 + r) odcinki asArray = (Array with: p with: a with: r))
    value: 'trasa + odcinek dolacza odcinek na koncu'.
sprawdz
    value: (t3 odcinki asArray = (Array with: p with: a with: r with: s))
    value: 'trasa + trasa laczy odcinki obu tras'.
sprawdz value: (t1 odcinki asArray = (Array with: p with: a)) value: 'lewa trasa sie nie zmienila'.
sprawdz value: (t2 odcinki asArray = (Array with: r with: s)) value: 'prawa trasa sie nie zmienila'.
sprawdz value: (zglasza value: [t1 + 'taki sobie tekst']) value: 'trasa + tekst -> blad'.
sprawdz value: (zglasza value: [t1 + 7]) value: 'trasa + liczba -> blad'.
sprawdz value: (zglasza value: [p + 'taki sobie tekst']) value: 'odcinek + tekst -> blad'.

Transcript showCr: '===== TESTY M3: trasa ====='.
sprawdz
    value: ((t3 odcinki collect: [:o | o class]) asSet size = 4)
    value: 'trasa zawiera odcinki 4 roznych klas'.
sprawdz
    value: ((t3 dystans * 10) rounded = 95)
    value: 'dystans trasy = 1.5 + 2.5 + 2 + 3.5 = 9.5 km'.
sprawdz value: (t3 czas = 48) value: 'czas trasy = 23 + 7 + 9 + 9 = 48 min'.
sprawdz
    value: ((t3 koszt * 100) rounded = 799)
    value: 'koszt trasy = 0 + 4.80 + 1.80 + 1.39 = 7.99 zl'.

Transcript showCr: '===== TESTY: planer ====='.
planer := PlanerPodrozy new.
sprawdz value: (planer trasy isEmpty) value: 'nowy planer jest pusty'.
planer dodaj: t1.
sprawdz value: (planer trasy size = 1) value: 'dodaj: zapisuje trase'.
sprawdz value: (zglasza value: [planer dodaj: 'tekst']) value: 'dodaj: tekstu -> blad'.
sprawdz value: (zglasza value: [planer dodaj: p]) value: 'dodaj: pojedynczego odcinka -> blad'.

Transcript showCr: '===== TESTY A: opoznienia ====='.
pa := Pieszo od: 'Oliwa' do: 'Zabianka' dystans: 1.5.
ab := Autobus od: 'Zabianka' do: 'Zaspa' dystans: 2.5.
sa := Samochod od: 'Wrzeszcz' do: 'Gdansk Glowny' dystans: 3.5.
ta := pa + ab.
sprawdz value: (ta czas = 30) value: 'czas trasy przed opoznieniem = 23 + 7 = 30 min'.
ab opoznienie: 10.
sprawdz value: (ab czas = 17) value: 'opoznienie 10 min: autobus 7 -> 17 min'.
sprawdz value: (ta czas = 40) value: 'opoznienie odcinka samo zmienia czas trasy'.
sa opoznienie: 5.
sprawdz value: (sa czas = 14) value: 'opoznienie 5 min: samochod 9 -> 14 min'.
sprawdz value: (zglasza value: [pa opoznienie: 5]) value: 'pieszo nie przyjmuje opoznien'.
sprawdz
    value: (zglasza value: [(Rower od: 'Zaspa' do: 'Wrzeszcz' dystans: 2) opoznienie: 5])
    value: 'rower nie przyjmuje opoznien'.
sprawdz value: (zglasza value: [ab opoznienie: - 3]) value: 'ujemne opoznienie -> blad'.
sprawdz value: (zglasza value: [ab opoznienie: 2.5]) value: 'opoznienie niecalkowite -> blad'.
sprawdz value: (ab czas = 17) value: 'bledne opoznienie nie zmienia czasu'.

Transcript showCr: '===== TESTY D: najtansza trasa ====='.
trasaA := (Samochod od: 'Oliwa' do: 'Wrzeszcz' dystans: 6) + (Pieszo od: 'Wrzeszcz' do: 'Gdansk Glowny' dystans: 3.5).
trasaB := (Pieszo od: 'Oliwa' do: 'Zabianka' dystans: 1.5) + (Autobus od: 'Zabianka' do: 'Gdansk Glowny' dystans: 8).
trasaC := (Rower od: 'Oliwa' do: 'Wrzeszcz' dystans: 6) + (Autobus od: 'Wrzeszcz' do: 'Gdansk Glowny' dystans: 3.5).
planer := PlanerPodrozy new.
planer
    dodaj: trasaA;
    dodaj: trasaB;
    dodaj: trasaC.
sprawdz
    value: (planer najtansza == trasaA)
    value: 'najtansza: samochod + pieszo (2.39 zl), a nie 4.80 ani 9.80 zl'.
sprawdz
    value: ((planer trasy select: [:t | t koszt < planer najtansza koszt]) isEmpty)
    value: 'zadna trasa nie jest tansza od wyniku'.
sprawdz
    value: (planer trasy asArray = (Array with: trasaA with: trasaB with: trasaC))
    value: 'najtansza nie zmienia planera'.
tylkoPieszo := (Pieszo od: 'Oliwa' do: 'Zaspa' dystans: 3.5) + (Pieszo od: 'Zaspa' do: 'Gdansk Glowny' dystans: 5).
tanszy := PlanerPodrozy new.
tanszy
    dodaj: trasaA;
    dodaj: tylkoPieszo.
sprawdz value: (tanszy najtansza == tylkoPieszo) value: 'dodanie tanszej trasy zmienia wynik'.
trasaB2 := (Pieszo od: 'Oliwa' do: 'Zabianka' dystans: 1) + (Autobus od: 'Zabianka' do: 'Gdansk Glowny' dystans: 9).
remis := PlanerPodrozy new.
remis
    dodaj: trasaB;
    dodaj: trasaB2.
sprawdz value: (remis najtansza == trasaB) value: 'remis: wygrywa trasa dodana wczesniej'.
sprawdz
    value: (zglasza value: [PlanerPodrozy new najtansza])
    value: 'pusty planer: najtansza -> blad'.
sprawdz
    value: (zglasza value: [PlanerPodrozy new porownajKoszty])
    value: 'pusty planer: porownajKoszty -> blad'.

Transcript showCr: '===== TESTY E: ekologia ====='.
sprawdz
    value: (((Array with: p with: r with: a with: s) collect: [:o | o emisjaCO2]) = #(0 0 175 525))
    value: 'emisja: pieszo 0, rower 0, autobus 2.5 x 70, samochod 3.5 x 150'.
sprawdz
    value: ((Autobus od: 'Zabianka' do: 'Zaspa' dystans: 5) emisjaCO2 = 350)
    value: 'emisja zalezy od dystansu: 2 razy dalej = 2 razy wiecej'.
sprawdz value: (t3 emisjaCO2 = 700) value: 'emisja trasy = 0 + 175 + 0 + 525 = 700 g'.
sprawdz
    value: (planer najbardziejEkologiczna == trasaC)
    value: 'najbardziej ekologiczna: rower + autobus (245 g), a nie 900 ani 560 g'.
sprawdz
    value: (zglasza value: [PlanerPodrozy new najbardziejEkologiczna])
    value: 'pusty planer: najbardziejEkologiczna -> blad'.
sprawdz
    value: (zglasza value: [PlanerPodrozy new porownajEmisje])
    value: 'pusty planer: porownajEmisje -> blad'.

Transcript showCr: '===== Zaliczone testy: ' , zaliczone size printString , ' ====='.