"
Represento el identificador de una ubicación de platea preferencial.

Responsabilidad: 
Parseo y valido el identificador recibido, extrayendo el número de ubicación necesario para el cálculo del costo.

Colaboradores: 
Colaboro con PlateaPreferencial, que utiliza mi mensaje numeroUbicacion para calcular el costo de la entrada. 

API pública y mensajes:
- ""conIdentificador: unIdentificador"" — creo una instancia a partir de un identificador de ubicación.
- ""numeroUbicacion"" — devuelvo el número de ubicación extraído.

Representación interna y puntos importantes: 
- Contiene la variable de instancia numeroUbicacion.
- Valida en su inicialización que el identificador sea válido; de lo contrario, dispara NombreDeUbicacionInvalida.


"
Class {
	#name : #IdentificadorPlateaPreferencial,
	#superclass : #Object,
	#instVars : [
		'numeroUbicacion'
	],
	#category : #TP1
}

{ #category : #'instance creation' }
IdentificadorPlateaPreferencial class >> conIdentificador: unIdentificador [
	^self new iniciarConIdentificador: unIdentificador.
]

{ #category : #initialization }
IdentificadorPlateaPreferencial >> iniciarConIdentificador: unIdentificador [
	[ numeroUbicacion := (unIdentificador last: 2) asNumber ]
	on: Error do: [ NombreDeUbicacionInvalida signal ].

]

{ #category : #accessing }
IdentificadorPlateaPreferencial >> numeroUbicacion [
	^ numeroUbicacion
]
