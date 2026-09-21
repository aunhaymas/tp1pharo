Class {
	#name : #Tarjeta,
	#superclass : #Object,
	#category : #TP1
}

{ #category : #'not defined category' }
Tarjeta class >> conNombre:unNombre [
 unNombre = 'Patagonia' ifTrue: [ ^TarjetaPatagonia new ].
TarjetaNoSoportada signal
]
