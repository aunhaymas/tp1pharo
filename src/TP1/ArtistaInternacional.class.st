Class {
	#name : #ArtistaInternacional,
	#superclass : #Artista,
	#category : #TP1
}

{ #category : #costo }
ArtistaInternacional >> costo [ 
	^(tarifa*2)/5 +1000.
]
