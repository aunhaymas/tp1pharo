Class {
	#name : #IdentificadorPlateaPreferencial,
	#superclass : #Object,
	#instVars : [
		'numeroUbicacion'
	],
	#category : #TP1
}

{ #category : #'instance creation' }
IdentificadorPlateaPreferencial class >> conIdentificador: unIdentificador [
	^self new iniciarConIdentificador: unIdentificador.
]

{ #category : #initialization }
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
