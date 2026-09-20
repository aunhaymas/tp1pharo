Class {
	#name : #PlateaPreferencial,
	#superclass : #Ubicacion,
	#instVars : [
		'numeroUbicacion'
	],
	#category : #TP1
}

{ #category : #intialization }
PlateaPreferencial >> iniciarConTarifa: unaTarifa conIdentificador: unID [
	super iniciarConTarifa: unaTarifa.
	numeroUbicacion := (unID last: 2) asNumber.
]
