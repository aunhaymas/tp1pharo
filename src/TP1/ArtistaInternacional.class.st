Class {
	#name : #ArtistaInternacional,
	#superclass : #Object,
	#instVars : [
		'nombre',
		'costo',
		'tarifa'
	],
	#category : #TP1
}

{ #category : #accessing }
ArtistaInternacional >> costo [ 
^(tarifa*2)/5 +1000.
]

{ #category : #intialization }
ArtistaInternacional >> iniciarConNombre: unNombre conTarifa: unaTarifa [
	nombre := unNombre  .
	tarifa := unaTarifa .
]
