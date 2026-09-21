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
	costo :=tarifa /  lugaresDisponibles .
	^costo.
]

{ #category : #cost }
VIP >> hayLugarDisponible [
	^lugaresDisponibles > 0.
]

{ #category : #intialization }
VIP >> iniciarConTarifa: unaTarifa conLugaresDisponibles: cantidadLugares [
	self iniciarConTarifa: unaTarifa.
	lugaresDisponibles := cantidadLugares.
]

{ #category : #cost }
VIP >> reservar [
	lugaresDisponibles := lugaresDisponibles -1.
	
]
