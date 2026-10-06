"
Clase: Artista
Represento un Artista que participa en un Evento.

Responsabilidad:
Defino el comportamiento común de los Artistas y el mensaje ""costo"", que debe ser implementado por cada tipo concreto de Artista.

Colaboradores:
Colaboro con la entidad Evento. Evento hace uso de mi mensaje ""costo"" para calcular el costo de una entrada.

API pública y mensajes:

- ""iniciarConTarifa: unaTarifa""  me inicializo con una tarifa.
- ""costo"" calcula el costo correspondiente al tipo concreto de Artista. Debe ser implementado en artistas concretos.

Representación interna y puntos importantes:

- Esta clase es superclase de ""ArtistaNacional"" y ""ArtistaInternacional"".
- Contiene el atributo ""tarifa"", utilizado por las subclases para calcular su costo.
- El mensaje ""costo"" se debe implementar en las subclases.
- El mensaje ""costo"" se utiliza de forma polimórfica por la entidad ""Evento""

"
Class {
	#name : #Artista,
	#superclass : #Object,
	#instVars : [
		'tarifa'
	],
	#category : #TP1
}

{ #category : #initialization }
Artista class >> conTarifa: unaTarifa [ 
		| artista |
	artista := self new.
	artista iniciarConTarifa: unaTarifa.
	^artista 
]

{ #category : #costo }
Artista >> costo [ 
self subclassResponsibility.
]

{ #category : #initialization }
Artista >> iniciarConTarifa: unaTarifa [
	tarifa := unaTarifa.
]
