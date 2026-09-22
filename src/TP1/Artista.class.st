Class {
	#name : #Artista,
	#superclass : #Object,
	#instVars : [
		'tarifa'
	],
	#category : #TP1
}

{ #category : #costo }
Artista >> costo [ 
self subclassResponsibility.
]

{ #category : #initialization }
Artista >> iniciarConTarifa: unaTarifa [
	tarifa := unaTarifa.
]
