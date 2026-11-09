OdcinekPodrozy subclass: Rower [
    predkosc [ ^15 ]
    czas [ ^super czas + 1 ]
    koszt [ ^self czas * 0.20s2 ]
]
