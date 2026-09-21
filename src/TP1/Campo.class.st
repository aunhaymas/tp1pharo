Class {
	#name : #Campo,
	#superclass : #Ubicacion,
	#category : #TP1
}

{ #category : #cost }
Campo >> costo [ 
 ^tarifa.
]

{ #category : #cost }
Campo >> reservar [ 
"Campo no tiene una capacidad limitada"
]
