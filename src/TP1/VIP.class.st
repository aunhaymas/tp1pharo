"
Clase: VIP
Represento una ubicación de tipo VIP de un Evento.

Responsabilidad:
Represento una ubicación concreta. Permito consultar mi disponibilidad y calcular el costo de una entrada segun la cantidad de lugares disponibles.

Colaboradores:
Colaboro únicamente con la entidad Evento, que utiliza mis mensajes para consultar disponibilidad y calcular el costo de una entrada.

API pública y mensajes:

- iniciarConTarifa: unaTarifa conLugaresDisponibles: cantidadLugares — me inicializo con una tarifa y una cantidad de lugares disponibles limitada.
- ""hayLugarDisponible"" — informo si existen lugares disponibles.
- ""reservar"" — disminuyo la cantidad de lugares disponibles.
- ""costo"" — calculo el costo de la ubicación según la cantidad de lugares disponibles.

Representación interna y puntos importantes:

- Esta clase hereda de ""Ubicacion"".
- Contiene el atributo lugaresDisponibles, que representa la cantidad de lugares que quedan disponibles.
- Utiliza el atributo ""tarifa"", definido en ""Ubicacion"", y ""lugaresDisponibles"", para calcular el costo. El costo aumenta a medida que disminuyen los lugares disponibles.
- Todos los métodos de esta clase están pensados para ser usados de forma polimórfica por la entidad Evento.
- El mensaje ""reservar"" disminuye en 1 el valor del atributo ""lugaresDisponibles"".

"
Class {
	#name : #VIP,
	#superclass : #Ubicacion,
	#instVars : [
		'lugaresDisponibles'
	],
	#category : #TP1
}

{ #category : #'as yet unclassified' }
VIP class >> conTarifa: unaTarifa conLugaresDisponibles: cantidadLugares [
^self new iniciarConTarifa: unaTarifa conLugaresDisponibles: cantidadLugares.
]

{ #category : #costo }
VIP >> costo [
	| costo |
	costo :=tarifa /  lugaresDisponibles .
	^costo.
]

{ #category : #disponibilidad }
VIP >> hayLugarDisponible [
	^lugaresDisponibles > 0.
]

{ #category : #initialization }
VIP >> iniciarConTarifa: unaTarifa conLugaresDisponibles: cantidadLugares [
	self iniciarConTarifa: unaTarifa.
	lugaresDisponibles := cantidadLugares.
]

{ #category : #reserva }
VIP >> reservar [
	lugaresDisponibles = 0 ifTrue: [ 
		NoHayLugarDisponible signal ].
	lugaresDisponibles := lugaresDisponibles -1.
	
]
