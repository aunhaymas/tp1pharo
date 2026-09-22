Class {
	#name : #TarjetaPatagonia,
	#superclass : #Object,
	#category : #TP1
}

{ #category : #pago }
TarjetaPatagonia >> aplicarDescuento: costo [
	^costo*0.8.
]
