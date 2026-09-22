Class {
	#name : #Artista,
	#superclass : #Object,
	#instVars : [
		'tarifa'
	],
	#category : #TP1
}

{ #category : #cost }
Artista >> costo [ 
self subclassResponsibility.
]

{ #category : #initialization }
Artista >> iniciarConTarifa: unaTarifa [
	tarifa := unaTarifa.
]
