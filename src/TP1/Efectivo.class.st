"
Clase: Efectivo
Represento un medio de pago en efectivo.

Responsabilidad:
Aplico el comportamiento correspondiente al pago en efectivo. No modifico el costo de la entrada.

Colaboradores:
Colaboro con la entidad Evento, que utiliza mi mensaje aplicarDescuento: para calcular el costo final de una entrada.

API pública y mensajes:

- ""aplicarDescuento: costo"" — retorno el costo sin aplicar ningún descuento.

Representación interna y puntos importantes:

- Esta clase no contiene atributos.
- Implemento el mensaje aplicarDescuento: de forma polimórfica respecto de los distintos medios de pago.

"
Class {
	#name : #Efectivo,
	#superclass : #Object,
	#category : #TP1
}

{ #category : #pago }
Efectivo >> aplicarDescuento: costo [
	^costo.
]
