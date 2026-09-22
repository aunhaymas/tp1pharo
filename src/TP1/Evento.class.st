"
Clase: Evento
Represento un evento que posee un Artista y una colección de Ubicaciones donde se pueden reservar entradas.

Responsabilidad:
Gestiono las ubicaciones disponibles de un evento y calculo el costo de sus entradas. También controlo la disponibilidad de las ubicaciones y reservo entradas.

Colaboradores:
Colaboro con las entidades Artista y Ubicacion. Utilizo el mensaje ""costo"" de Artista y Ubicacion para calcular el costo de una entrada, y utilizo los mensajes hayLugarDisponible y reservar de Ubicacion para consultar disponibilidad y realizar las reservas. También colaboro con los medios de pago mediante el mensaje aplicarDescuento.

API pública y mensajes:

- ""iniciarConArtista: unArtista"" — inicializo el evento con un artista.
- ""registrarUbicacionCampo: unaUbicacion tarifa: unaTarifa"" — registro una ubicación de tipo Campo.
- ""registrarUbicacionPlateaPreferencial: unId tarifa: unaTarifa"" — registro una ubicación de tipo Platea Preferencial.
- ""registrarUbicacionVIP: unaUbicacion tarifa: unaTarifa lugaresDisponibles: lugaresDisponibles"" — registro una ubicación de tipo VIP con una cantidad determinada de lugares disponibles.
- ""costoDeEntradaEnUbicacion: unaUbicacion pagandoCon: metodoDePago"" — calculo el costo de una entrada en una ubicación aplicando el descuento correspondiente al medio de pago.
- ""entradaMasBarataPagandoCon: metodoDePago"" — obtengo el costo de la entrada más barata entre las ubicaciones disponibles. No se consideran ubicaciones sin lugares disponibles
- ""reservarEntradaEnUbicacion: unaUbicacion pagandoCon: metodoDePago"" — calculo el costo y realizo la reserva de una entrada en la ubicación indicada.

Ejemplo:

""evento := Evento new iniciarConArtista: artista.""

Representación interna y puntos importantes:

- Contiene el atributo ""artista"" de tipo Artista, que representa al artista asociado al evento.
- Contiene el atributo ""ubicaciones"", que guarda al conjunto de ubicaciones totales del evento.
- El costo de una entrada se calcula combinando: el costo del artista + el costo de la ubicación y a esa suma aplicándole el descuento del medio de pago.
- La disponibilidad y reserva de las ubicaciones se gestionan con mensajes polimórficos de la clase Ubicacion.
- ""entradaMasBarataPagandoCon:"" solamente consulta los costos sin realizar reservas.
- ""reservarEntradaEnUbicacion:pagandoCon:"" verifica la disponibilidad antes de realizar la reserva.

"
Class {
	#name : #Evento,
	#superclass : #Object,
	#instVars : [
		'artista',
		'ubicaciones'
	],
	#category : #TP1
}

{ #category : #'costo de entrada' }
Evento >> costoDeEntradaEnUbicacion: unaUbicacion pagandoCon: metodoDePago [
	| ubicacion costo |
	
	ubicacion:= ubicaciones at: unaUbicacion ifAbsent: [ UbicacionNoRegistrada signal ].
	costo := artista costo + ubicacion costo.
	costo := metodoDePago aplicarDescuento: costo.
	^costo.
]

{ #category : #'costo de entrada' }
Evento >> entradaMasBarataPagandoCon: metodoDePago [
    | costoMinimo |
    costoMinimo := Float infinity.
    ubicaciones keysDo: [ :id |
        | ubicacion costo |
        ubicacion := ubicaciones at: id.
        ubicacion hayLugarDisponible ifTrue: [
            costo := self costoDeEntradaEnUbicacion: id pagandoCon: metodoDePago.
            costoMinimo := costoMinimo min: costo.].
    ].
	costoMinimo = Float infinity ifTrue: [NoHayEntradasDisponibles signal].
    ^costoMinimo
]

{ #category : #initialization }
Evento >> iniciarConArtista: unArtista [
	artista := unArtista.
	
]

{ #category : #initialization }
Evento >> initialize [ 
	super initialize.
	ubicaciones := Dictionary new.
]

{ #category : #'registro de ubicaciones' }
Evento >> registrarUbicacionCampo: unaUbicacion tarifa: unaTarifa [
	|ubicacion|
	ubicacion  := Campo new iniciarConTarifa: unaTarifa .
	ubicaciones at: unaUbicacion put:ubicacion.
]

{ #category : #'registro de ubicaciones' }
Evento >> registrarUbicacionPlateaPreferencial: unId tarifa: unaTarifa [
	|ubicacion|
	ubicacion := PlateaPreferencial new iniciarConTarifa: unaTarifa conIdentificador: unId.
	ubicaciones at: unId put:ubicacion.
]

{ #category : #'registro de ubicaciones' }
Evento >> registrarUbicacionViP: unaUbicacion tarifa: unaTarifa lugaresDisponibles: lugaresDisponibles [
	|ubicacion|
	ubicacion := VIP new iniciarConTarifa: unaTarifa conLugaresDisponibles: lugaresDisponibles.
	ubicaciones at: unaUbicacion put: ubicacion.
]

{ #category : #'costo de entrada' }
Evento >> reservarEntradaEnUbicacion: unaUbicacion pagandoCon: metodoDePago [
	| costo ubicacion |
	ubicacion:=(ubicaciones at: unaUbicacion).
	ubicacion hayLugarDisponible ifFalse: [ NoHayLugarDisponible signal ].
	costo:= self costoDeEntradaEnUbicacion: unaUbicacion  pagandoCon: metodoDePago.
	ubicacion reservar.
	^costo.
]
