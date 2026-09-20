Class {
	#name : #ArtistaNacional,
	#superclass : #Object,
	#instVars : [
		'nombre',
		'costo',
		'tarifa'
	],
	#category : #TP1
}

{ #category : #accessing }
ArtistaNacional >> costo [ 
^tarifa log.
]

{ #category : #intialization }
ArtistaNacional >> iniciarConNombre: unNombre conTarifa: unaTarifa [
	nombre := unNombre.
	tarifa := unaTarifa.
]
