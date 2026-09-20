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
	^tarifa /  lugaresDisponibles .
]

{ #category : #intialization }
VIP >> iniciarConTarifa: unaTarifa conLugaresDisponibles: cantidadLugares [
	super iniciarConTarifa: unaTarifa.
	lugaresDisponibles := cantidadLugares.
]
