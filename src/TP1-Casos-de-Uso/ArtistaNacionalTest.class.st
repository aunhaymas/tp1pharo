Class {
	#name : #ArtistaNacionalTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
ArtistaNacionalTest >> testCalcularCostoAplicaLaFormulaCorrespondiente [
    | artista costoEsperado |
    artista := ArtistaNacional new iniciarConTarifa: 100.
    costoEsperado := 100 log.
    self assert: artista costo closeTo: costoEsperado precision: 0.0001.
    artista := ArtistaNacional new iniciarConTarifa: 1000.
    costoEsperado := 1000 log.
    self assert: artista costo closeTo: costoEsperado precision: 0.0001.
]
