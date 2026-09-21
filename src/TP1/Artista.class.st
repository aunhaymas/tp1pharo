Class {
	#name : #Artista,
	#superclass : #Object,
	#instVars : [
		'nombre',
		'tarifa'
	],
	#category : #TP1
}

{ #category : #intialization }
Artista >> conTarifa: unaTarifa [
	tarifa := unaTarifa.
]

{ #category : #cost }
Artista >> costo [ 
self subclassResponsibility.
]
