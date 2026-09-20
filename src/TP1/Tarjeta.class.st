Class {
	#name : #Tarjeta,
	#superclass : #Object,
	#category : #TP1
}

{ #category : #'as yet unclassified' }
Tarjeta class >> conNombre:unNombre [
 unNombre = 'Patagonia' ifTrue: [ ^TarjetaPatagonia new ].
]
