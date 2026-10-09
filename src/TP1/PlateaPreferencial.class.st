"
Clase: PlateaPreferencial
Represento una ubicación de tipo PlateaPreferencial de un Evento.

Responsabilidad:
Represento una ubicación concreta. Permito consultar mi disponibilidad y calcular el costo de una entrada.

Colaboradores:
Colaboro únicamente con la entidad Evento, que utiliza mis mensajes para consultar disponibilidad y calcular el costo de una entrada.

API pública y mensajes:

- ""iniciarConTarifa: unaTarifa conIdentificador: unID "" me inicializo con una tarifa y un identificador de ubicación.
- ""hayLugarDisponible"" — informo que siempre existe un lugar disponible.
- ""reservar"" — no modifica mi estado porque no tengo una cantidad limitada de lugares.
- ""costo"" — informo el costo de la ubicación usando el atributo numeroUbicacion.

Representación interna y puntos importantes:

- Esta clase hereda de ""Ubicacion"".
- Contiene el atributo numeroUbicacion, que se obtiene a partir de los últimos dos caracteres del identificador recibido en el mensaje ""iniciarConTarifa: unaTarifa conIdentificador: unID "".
- Utiliza el atributo ""tarifa"", definido en ""Ubicacion"", y ""numeroUbicacion"", para calcular el costo.
- Todos los métodos de esta clase están pensados para ser usados de forma polimórfica por la entidad Evento.
- El mensaje ""reservar"" no modifica el estado de la ubicación porque esta clase concreta no tiene una capacidad limitada.

"
Class {
	#name : #PlateaPreferencial,
	#superclass : #Ubicacion,
	#instVars : [
		'numeroUbicacion'
	],
	#category : #TP1
}

{ #category : #'as yet unclassified' }
PlateaPreferencial class >> conTarifa: unaTarifa conIdentificador: unIdentificador [
^ self new iniciarConTarifa: unaTarifa conIdentificador: unIdentificador.
]

{ #category : #costo }
PlateaPreferencial >> costo [
 ^numeroUbicacion * tarifa
]

{ #category : #disponibilidad }
PlateaPreferencial >> hayLugarDisponible [
	^true.
]

{ #category : #initialization }
PlateaPreferencial >> iniciarConTarifa: unaTarifa conIdentificador: unIdentificador [

	self iniciarConTarifa: unaTarifa.
	unIdentificador size < 2 ifTrue: 
	[ NombreDeUbicacionInvalida signal ].

	[ numeroUbicacion := (unIdentificador last: 2) asNumber ]
	on: Error do: [ NombreDeUbicacionInvalida signal ].

]

{ #category : #reserva }
PlateaPreferencial >> reservar [ 
"Platea no tiene una capacidad limitada"
]
