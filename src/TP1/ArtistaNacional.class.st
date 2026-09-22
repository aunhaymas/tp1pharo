"
Clase: Artista Nacional
Represento un Artista concreto que participa en un Evento

Responsabilidad:
Calculo el costo concreto de un Artista nacional, mediante el uso de un mensaje polimórfico.

Colaboradores:
Colaboro únicamente con la entidad Evento. Evento hace uso de mi mensaje costo en su cálculo del costo de una entrada

API pública y mensajes:
- ""iniciarConTarifa: unaTarifa"" 		me inicializo con una tarifa.
- ""costo""		 								calcula el costo del artista nacional.
- Me instancio mediante el mensaje ArtistaNacional new iniciarConTarifa: unaTarifa.
	artista := ArtistaNacional new iniciarConTarifa: 1500.
	
Representación interna y puntos importantes:
- Esta clase hereda de Artista.
- El mensaje ""costo"" de la clase Artista se implementa acá.
- El mensaje ""costo"" se implementa usando el atributo ""tarifa"", definido en la clase Artista
- ""costo"" se usa de forma polimórfica, para que la clase que la usa no sepa qué clase de Artista es.


"
Class {
	#name : #ArtistaNacional,
	#superclass : #Artista,
	#category : #TP1
}

{ #category : #costo }
ArtistaNacional >> costo [ 
^tarifa log.
]
