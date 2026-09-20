Class {
	#name : #Evento,
	#superclass : #Object,
	#instVars : [
		'artista',
		'ubicaciones'
	],
	#category : #TP1
}

{ #category : #'as yet unclassified' }
Evento class >> crearConArtista: unArtista conTarifa: unaTarifa [
	^ self new
		iniciarConArtista: unArtista
		conTarifa: unaTarifa
]

{ #category : #'costo de entrada' }
Evento >> costoDeEntradaEnUbicacion: unaUbicacion pagandoCon: metodoDePago [
	| ubicacion costo |
	ubicacion:= ubicaciones at: unaUbicacion.
	costo := artista costo + ubicacion costo.
	costo := metodoDePago aplicarDescuento: costo.
	^costo.
]

{ #category : #'as yet unclassified' }
Evento >> iniciarConArtista: unArtista conTarifa: unaTarifa [
	artista := ArtistaNacional new iniciarConNombre: unArtista  conTarifa: unaTarifa.
	^ self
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
