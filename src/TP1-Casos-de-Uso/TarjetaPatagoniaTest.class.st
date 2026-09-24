Class {
	#name : #TarjetaPatagoniaTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
TarjetaPatagoniaTest >> testAplicarDescuentoReduceElCostoUnVeintePorCiento [
	| tarjeta costo costoEsperado |
	tarjeta := TarjetaPatagonia new.
	costo := 1000.
	costoEsperado:=1000*0.8.
	self assert: (tarjeta aplicarDescuento: costo) equals: costoEsperado .
]
