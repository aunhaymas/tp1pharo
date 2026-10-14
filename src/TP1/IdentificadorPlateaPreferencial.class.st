Class {
	#name : #IdentificadorPlateaPreferencial,
	#superclass : #Object,
	#instVars : [
		'numeroUbicacion'
	],
	#category : #TP1
}

{ #category : #'as yet unclassified' }
IdentificadorPlateaPreferencial class >> conIdentificador: unIdentificador [
	^self new iniciarConIdentificador: unIdentificador.
]

{ #category : #'as yet unclassified' }
IdentificadorPlateaPreferencial >> iniciarConIdentificador: unIdentificador [
	unIdentificador size < 2 ifTrue: 
	[ NombreDeUbicacionInvalida signal ].

	[ numeroUbicacion := (unIdentificador last: 2) asNumber ]
	on: Error do: [ NombreDeUbicacionInvalida signal ].

]

{ #category : #accessing }
IdentificadorPlateaPreferencial >> numeroUbicacion [
	^ numeroUbicacion
]
