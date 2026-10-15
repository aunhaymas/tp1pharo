"
Clase: Tarjeta Represento un medio de pago con tarjeta. 

Responsabilidad: Aplico el comportamiento correspondiente al pago con tarjeta. Aplico un descuento del 20% sobre el costo final de la entrada. 

Colaboradores: Colaboro con la entidad Evento, que utiliza mi mensaje aplicarDescuento: para calcular el costo final de una entrada. 

API pública y mensajes: • ""conNombre: unNombre"" — creo una instancia de Tarjeta a partir de un nombre. • ""aplicarDescuento: costo"" — retorno el costo aplicando un descuento del 20%. 

Representación interna y puntos importantes:
- Esta clase no contiene atributos. 
- Implemento el mensaje aplicarDescuento: de forma polimórfica respecto de los distintos medios de pago.
"
Class {
	#name : #Tarjeta,
	#superclass : #Object,
	#category : #TP1
}

{ #category : #'instance creation' }
Tarjeta class >> conNombre:unNombre [
^self new.
]

{ #category : #pago }
Tarjeta >> aplicarDescuento: costo [
	^costo*0.8.
]
