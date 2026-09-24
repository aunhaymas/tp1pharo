Class {
	#name : #PlateaPreferencialTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
PlateaPreferencialTest >> testCalcularCostoDeUnaPlateaPreferencialUtilizaSuNumeroDeUbicacion [
	|platea costoEsperado|
	platea := PlateaPreferencial new iniciarConTarifa: 10 conIdentificador: 'ahm90'.
	costoEsperado := 900.
	self assert: platea costo equals: costoEsperado.
	
	platea := PlateaPreferencial new iniciarConTarifa: 10 conIdentificador: 'lmndlce80'.
	costoEsperado := 800.
	self assert: platea costo equals: costoEsperado.
]

{ #category : #tests }
PlateaPreferencialTest >> testCrearPlateaPreferencialConNombreInvalidoLanzaExceptionNombreDeUbicacionInvalida [
    self should: [
        PlateaPreferencial new
            iniciarConTarifa: 1
            conIdentificador: 'ahm'
    ] raise: NombreDeUbicacionInvalida.
    self should: [
        PlateaPreferencial new
            iniciarConTarifa: 1
            conIdentificador: 'ahm1'
    ] raise: NombreDeUbicacionInvalida.
    self should: [
        PlateaPreferencial new
            iniciarConTarifa: 1
            conIdentificador: '1'
    ] raise: NombreDeUbicacionInvalida.
]

{ #category : #tests }
PlateaPreferencialTest >> testUnCampoRecienCreadoTieneLugarDisponible [
	|platea|
	platea := PlateaPreferencial new iniciarConTarifa: 10 conIdentificador: 'ahm90'.
	self assert: platea hayLugarDisponible equals: true.
]
