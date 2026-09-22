Class {
	#name : #Ubicacion,
	#superclass : #Object,
	#instVars : [
		'tarifa'
	],
	#category : #TP1
}

{ #category : #costo }
Ubicacion >> costo [
 self subclassResponsibility.
]

{ #category : #disponibilidad }
Ubicacion >> hayLugarDisponible [
	self subclassResponsibility.
]

{ #category : #initialization }
Ubicacion >> iniciarConTarifa: unaTarifa [
tarifa :=unaTarifa.
]

{ #category : #reserva }
Ubicacion >> reservar [
	self subclassResponsibility.
]
