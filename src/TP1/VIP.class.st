Class {
	#name : #VIP,
	#superclass : #Ubicacion,
	#instVars : [
		'lugaresDisponibles'
	],
	#category : #TP1
}

{ #category : #cost }
VIP >> costo [
	| costo |
	lugaresDisponibles = 0 ifTrue: [ 
		NoHayLugarDisponible signal ].
	costo :=tarifa /  lugaresDisponibles .
	^costo.
]

{ #category : #intialization }
VIP >> iniciarConTarifa: unaTarifa conLugaresDisponibles: cantidadLugares [
	self iniciarConTarifa: unaTarifa.
	lugaresDisponibles := cantidadLugares.
]

{ #category : #cost }
VIP >> reservar [
	lugaresDisponibles = 0 ifTrue: [ 
		NoHayLugarDisponible signal  ].
	lugaresDisponibles := lugaresDisponibles -1.
	
]
