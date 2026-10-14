"
Clase: Ubicacion
Represento una ubicación de un Evento en donde se pueden reservar entradas.

Responsabilidad:
Defino el comportamientode las ubicaciones de un evento. Defino los mensajes que deben implementar las ubicaciones concretas para consultar su disponibilidad, reservar una entrada y calcular costo.

Colaboradores:
Colaboro únicamente con la entidad Evento, que utiliza mis mensajes para consultar la disponibilidad, calcular el costo y reservar.
Evento es quien crea las instancias concretas PlateaPreferencial, Campo, y VIP

API pública y mensajes:

- ""iniciarConTarifa: unaTarifa"" — me inicializo con una tarifa específica.
- ""hayLugarDisponible"" — informo si existe un lugar disponible para reservar.
- ""reservar"" — realizo la reserva de un lugar disponible.
- ""costo"" — calculo el costo correspondiente a la ubicación concreta.

Representación interna y puntos importantes:

- Esta clase es superclase de ""Campo"", ""PlateaPreferencial"" y ""VIP"".
- Contiene el atributo ""tarifa"", utilizado por las subclases para calcular su costo.
- Los mensajes ""hayLugarDisponible"", ""reservar"" y ""costo"" deben ser implementados por las subclases.
- Los mensajes ""hayLugarDisponible"", ""reservar"" y ""costo"" se utilizan de forma polimórfica por la entidad ""Evento"".
"
Class {
	#name : #Ubicacion,
	#superclass : #Object,
	#instVars : [
		'tarifa'
	],
	#category : #TP1
}

{ #category : #'instance creation' }
Ubicacion class >> conTarifa: unaTarifa [
  |unaUbicacion|
	unaUbicacion := self new.
	unaUbicacion iniciarConTarifa: unaTarifa .
	^unaUbicacion
]

{ #category : #costo }
Ubicacion >> costo [
 self subclassResponsibility.
]

{ #category : #disponibilidad }
Ubicacion >> hayLugarDisponible [
	self subclassResponsibility.
]

{ #category : #initialization }
Ubicacion >> iniciarConTarifa: unaTarifa [
tarifa :=unaTarifa.
]

{ #category : #reserva }
Ubicacion >> reservar [
	self subclassResponsibility.
]
