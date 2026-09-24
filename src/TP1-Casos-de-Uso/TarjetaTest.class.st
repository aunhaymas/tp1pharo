Class {
	#name : #TarjetaTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
TarjetaTest >> test04TarjetaConNombreInvalidoNoSeSoporta [

	self should: [Tarjeta conNombre: 'T4RJ374 1NV4L1D4'] raise: TarjetaNoSoportada.
	
	
]
