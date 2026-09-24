Class {
	#name : #ArtistaInternacionalTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
ArtistaInternacionalTest >> testCalcularCostoAplicaLaFormulaCorrespondiente [
    | artista costoEsperado |
    artista := ArtistaInternacional new iniciarConTarifa: 100.
    costoEsperado := (100 * 2) / 5 + 1000.    
    self assert: artista costo closeTo: costoEsperado precision: 0.0001.
]
