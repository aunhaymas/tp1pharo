Class {
	#name : #PlateaPreferencial,
	#superclass : #Ubicacion,
	#instVars : [
		'numeroUbicacion'
	],
	#category : #TP1
}

{ #category : #costo }
PlateaPreferencial >> costo [
 ^numeroUbicacion * tarifa
]

{ #category : #disponibilidad }
PlateaPreferencial >> hayLugarDisponible [
	^true.
]

{ #category : #initialization }
PlateaPreferencial >> iniciarConTarifa: unaTarifa conIdentificador: unID [
	self iniciarConTarifa: unaTarifa.
	numeroUbicacion := (unID last: 2) asNumber.
]

{ #category : #reserva }
PlateaPreferencial >> reservar [ 
"Platea no tiene una capacidad limitada"
]
