Class {
	#name : #EfectivoTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
EfectivoTest >> testAplicarDescuentoReduceRetornaElMismoCosto [
	| efectivo costo costoEsperado  |
	efectivo := Efectivo new.
	costo := 1000.
	costoEsperado:=1000.
	self assert: (efectivo aplicarDescuento: costo) equals: costoEsperado .
]
