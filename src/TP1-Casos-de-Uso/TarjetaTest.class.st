Class {
	#name : #TarjetaTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
TarjetaTest >> test01TarjetaAplicaDescuentoCorrespondiente [
| tarjeta costoOriginal costoConDescuento | 
"Arrange" 
tarjeta := Tarjeta conNombre: 'Patagonia'. costoOriginal := 1000.
"Act" 
costoConDescuento := tarjeta aplicarDescuento: costoOriginal. 
"Assert" 
self assert: costoConDescuento equals: 800
	
	
]
