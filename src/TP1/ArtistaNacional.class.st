"
Please comment me using the following template inspired by Class Responsibility Collaborator (CRC) design:

Clase:
Represento un Artista Nacional que participa en un Evento

Responsabilidad:


For the Collaborators Part: State my main collaborators and one line about how I interact with them.

Public API and Key Messages

- message one
- message two
- (for bonus points) how to create instances.

   One simple example is simply gorgeous.

Internal Representation and Key Implementation Points.


    Implementation Points
"
Class {
	#name : #ArtistaNacional,
	#superclass : #Artista,
	#category : #TP1
}

{ #category : #accessing }
ArtistaNacional >> costo [ 
^tarifa log.
]
