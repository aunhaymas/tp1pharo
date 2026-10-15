Class {
	#name : #IdentificadorPlateaTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
IdentificadorPlateaTest >> test01IdentificadorValidoExtraeNumeroDeUbicacion [
| identificador |
identificador := IdentificadorPlateaPreferencial conIdentificador: 'M912'.
self assert: identificador numeroUbicacion equals: 12.
]

{ #category : #tests }
IdentificadorPlateaTest >> test02IdentificadorConCadenaCortaLanzaExcepcion [
"Arrange, Act &amp; Assert" 
self should: [ IdentificadorPlateaPreferencial conIdentificador: 'A' ] raise: NombreDeUbicacionInvalida
]

{ #category : #tests }
IdentificadorPlateaTest >> test03IdentificadorConCaracteresNoNumericosLanzaExcepcion [
self should: [ IdentificadorPlateaPreferencial conIdentificador: 'ABXY' ] raise: NombreDeUbicacionInvalida
]
