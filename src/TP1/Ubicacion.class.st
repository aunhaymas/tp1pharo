Class {
	#name : #Ubicacion,
	#superclass : #Object,
	#instVars : [
		'tarifa'
	],
	#category : #TP1
}

{ #category : #cost }
Ubicacion >> costo [
	self SubclassResponsibility .
]

{ #category : #intialization }
Ubicacion >> iniciarConTarifa: unaTarifa [
tarifa :=unaTarifa .
]
