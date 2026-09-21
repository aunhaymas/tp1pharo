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
 ^self subclassResponsibility.
]

{ #category : #cost }
Ubicacion >> hayLugarDisponible [
	^self subclassResponsibility.
]

{ #category : #intialization }
Ubicacion >> iniciarConTarifa: unaTarifa [
tarifa :=unaTarifa.
]

{ #category : #cost }
Ubicacion >> reservar [
	^self subclassResponsibility.
]
