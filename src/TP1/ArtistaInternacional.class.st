Class {
	#name : #ArtistaInternacional,
	#superclass : #Artista,
	#category : #TP1
}

{ #category : #accessing }
ArtistaInternacional >> costo [ 
	^(tarifa*2)/5 +1000.
]
