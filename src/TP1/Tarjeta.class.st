"
Clase: Tarjeta
Represento una tarjeta como medio de pago.

Responsabilidad:
Creo la tarjeta correspondiente al nombre recibido, siempre y cuando el nombre sea válido.

Colaboradores:
Colaboro con TarjetaPatagonia, que representa un medio de pago.

API pública y mensajes:

- ""conNombre: unNombre"" — creo una tarjeta del tipo indicado. Si el nombre no corresponde a una tarjeta soportada, se informa la situación mediante la excepción TarjetaNoSoportada.
	tarjeta := Tarjeta conNombre: 'Patagonia'.

Representación interna y puntos importantes:

- Esta clase no contiene atributos.
- El mensaje ""conNombre:"" es un mensaje de clase utilizado como punto de creación de las tarjetas.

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
