"
Clase: TarjetaPatagonia
Represento una tarjeta Patagonia como medio de pago.

Responsabilidad:
Aplico el descuento correspondiente al pago realizado con una tarjeta Patagonia.

Colaboradores:
Colaboro con la entidad Evento, que utiliza mi mensaje aplicarDescuento: para calcular el costo final de una entrada.

API pública y mensajes:

- ""aplicarDescuento: costo"" — aplico un descuento del 20% sobre el costo recibido.
	costo := TarjetaPatagonia new aplicarDescuento: 100
	costo ahora vale 80.
Representación interna y puntos importantes:

- Esta clase no contiene atributos.
- Implemento el mensaje aplicarDescuento: de forma polimórfica junto a otros medios de pago como Efectivo.

"
Class {
	#name : #TarjetaPatagonia,
	#superclass : #Object,
	#category : #TP1
}

{ #category : #pago }
TarjetaPatagonia >> aplicarDescuento: costo [
	^costo*0.8.
]
