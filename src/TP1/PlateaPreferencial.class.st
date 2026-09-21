Class {
	#name : #PlateaPreferencial,
	#superclass : #Ubicacion,
	#instVars : [
		'numeroUbicacion'
	],
	#category : #TP1
}

{ #category : #cost }
PlateaPreferencial >> costo [
 ^numeroUbicacion * tarifa
]

{ #category : #cost }
PlateaPreferencial >> hayLugarDisponible [
	^true.
]

{ #category : #intialization }
PlateaPreferencial >> iniciarConTarifa: unaTarifa conIdentificador: unID [
	self iniciarConTarifa: unaTarifa.
	numeroUbicacion := (unID last: 2) asNumber.
]

{ #category : #cost }
PlateaPreferencial >> reservar [ 
"Platea no tiene una capacidad limitada"
]
