Class {
	#name : #Artista,
	#superclass : #Object,
	#instVars : [
		'nombre',
		'tarifa'
	],
	#category : #TP1
}

{ #category : #cost }
Artista >> costo [ 
^self subclassResponsibility.
]

{ #category : #intialization }
Artista >> iniciarConNombre: unNombre conTarifa: unaTarifa [
	nombre := unNombre.
	tarifa := unaTarifa.
]
