"
Clase: Campo
Represento una ubicación de tipo Campo de un Evento.

Responsabilidad:
Represento una ubicación concreta. Permito consultar mi disponibilidad y calcular el costo de una entrada.

Colaboradores:
Colaboro únicamente con la entidad Evento, que utiliza mis mensajes para consultar disponibilidad y calcular el costo de una entrada.

API pública y mensajes:

- ""iniciarConTarifa: unaTarifa"" — me inicializo con una tarifa específica.
- ""hayLugarDisponible"" — informo que siempre existe un lugar disponible.
- ""reservar"" — no modifica mi estado porque no tengo una cantidad limitada de lugares.
- ""costo"" — informo el costo de la ubicación.

Representación interna y puntos importantes:

- Esta clase hereda de ""Ubicacion"".
- Utiliza el atributo ""tarifa"", definido en ""Ubicacion"", para calcular el costo.
- Todos los métodos de esta clase están pensados para ser usados de forma polimórfica por la entidad Evento.
- El mensaje ""reservar"" no modifica el estado de la ubicación porque esta clase concreta no tiene una capacidad limitada.

"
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
