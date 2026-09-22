Class {
	#name : #Tarjeta,
	#superclass : #Object,
	#category : #TP1
}

{ #category : #'instance creation' }
Tarjeta class >> conNombre:unNombre [
 unNombre = 'Patagonia' ifTrue: [ ^TarjetaPatagonia new ].
TarjetaNoSoportada signal
]
