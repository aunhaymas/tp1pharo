Class {
	#name : #Campo,
	#superclass : #Ubicacion,
	#category : #TP1
}

{ #category : #costo }
Campo >> costo [ 
 ^tarifa.
]

{ #category : #disponibilidad }
Campo >> hayLugarDisponible [
	^true.
]

{ #category : #reserva }
Campo >> reservar [ 
"Campo no tiene una capacidad limitada"
]
