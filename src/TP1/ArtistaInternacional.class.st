"
Clase: ArtistaInternacional
Represento un Artista concreto que participa en un Evento

Responsabilidad:
Calculo el costo concreto de un Artista Internacional, mediante el uso de un mensaje polimórfico.

Colaboradores:
Colaboro únicamente con la entidad Evento. Evento hace uso de mi mensaje costo en su cálculo del costo de una entrada

API pública y mensajes:
- ""iniciarConTarifa: unaTarifa"" 		me inicializo con una tarifa.
- ""costo""		 								calcula el costo del artista internacional.
- Me instancio mediante el mensaje ArtistaInternacional new iniciarConTarifa: unaTarifa.
	artista := ArtistaInternacional new iniciarConTarifa: 1500.
	
Representación interna y puntos importantes:
- Esta clase hereda de Artista.
- El mensaje ""costo"" de la clase Artista se implementa acá.
- El mensaje ""costo"" se implementa usando el atributo ""tarifa"", definido en la clase Artista
- ""costo"" se usa de forma polimórfica, para que la clase que la usa no sepa qué clase de Artista es.


"
Class {
	#name : #ArtistaInternacional,
	#superclass : #Artista,
	#category : #TP1
}

{ #category : #costo }
ArtistaInternacional >> costo [ 
	^(tarifa*2)/5 +1000.
]
