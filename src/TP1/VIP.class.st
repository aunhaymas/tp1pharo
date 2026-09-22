Class {
	#name : #VIP,
	#superclass : #Ubicacion,
	#instVars : [
		'lugaresDisponibles'
	],
	#category : #TP1
}

{ #category : #costo }
VIP >> costo [
	| costo |
	costo :=tarifa /  lugaresDisponibles .
	^costo.
]

{ #category : #disponibilidad }
VIP >> hayLugarDisponible [
	^lugaresDisponibles > 0.
]

{ #category : #initialization }
VIP >> iniciarConTarifa: unaTarifa conLugaresDisponibles: cantidadLugares [
	self iniciarConTarifa: unaTarifa.
	lugaresDisponibles := cantidadLugares.
]

{ #category : #reserva }
VIP >> reservar [
	lugaresDisponibles := lugaresDisponibles -1.
	
]
