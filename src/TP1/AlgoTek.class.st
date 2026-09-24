"
Clase: AlgoTek
Represento el sistema AlgoTek (Sistema de gestión de entradas), encargado de gestionar eventos y el costo de las entradas a esos eventos.

Responsabilidad:
Manejo los eventos registrados en el sistema y permito registrar artistas y ubicaciones. También permito consultar el costo de las entradas de los eventos.

Colaboradores:
Colaboro con la entidad Evento, a la cual delego las operaciones de cada evento. También colaboro indirectamente con Artista, Ubicacion y los medios de pago mediante los mensajes que envío a cada Evento.

API pública y mensajes:

- ""registrarEvento:deArtistaNacional:conTarifaArtista:"" — creo una instancia de AlgoTek con un evento asociado a un artista nacional.
- ""registrarEvento:deArtistaInternacional:conTarifaArtista:"" — creo un sistema AlgoTek con un evento asociado a un artista internacional.
- ""paraEvento:registrarUbicacionCampo:tarifa:"" — registro una ubicacion Campo en un evento previamente guardado.
- ""paraEvento:registrarUbicacionPlateaPreferencial:tarifa:"" — registro una ubicacion PlateaPreferencial en un evento previamente guardado.
- ""paraEvento:registrarUbicacionVIP:tarifa:lugaresDisponibles:"" — registro una ubicacion VIP en un evento previamente guardado.
- ""costoEntradaPara:enUbicacion:pagandoCon:"" — obtengo el costo de una entrada y realizo la reserva de la ubicacion.
- ""entradaMasBarataPara:pagandoCon:"" — consulto el costo de la entrada más barata disponible de un evento.

Representación interna y puntos importantes:

- Contiene el atributo ""eventos"", que relaciona cada identificador de evento con su correspondiente objeto ""Evento"".
- Las operaciones específicas de cada evento son delegadas a su objeto ""Evento"".
- Los mensajes de creación de eventos permiten crear una instancia de ""AlgoTek"" registrando un evento con un artista nacional o internacional.
- La clase utiliza polimorfismo al delegar en los objetos ""Artista"", ""Ubicacion"" y ""metodoDePago"", sin conocer sus implementaciones concretas.

"
Class {
	#name : #AlgoTek,
	#superclass : #Object,
	#instVars : [
		'eventos'
	],
	#category : #TP1
}

{ #category : #'instance creation' }
AlgoTek class >> registrarEvento: unEvento deArtistaInternacional: unArtista conTarifaArtista: unaTarifa [
		|newAlgoTek |
	newAlgoTek := self new iniciarConEvento: unEvento conArtistaInternacional: unArtista conTarifaArtista: unaTarifa .
	^newAlgoTek.

]

{ #category : #'instance creation' }
AlgoTek class >> registrarEvento: unEvento deArtistaNacional: unArtista conTarifaArtista: unaTarifa [ 
	|newAlgoTek |
	newAlgoTek := self new iniciarConEvento: unEvento conArtistaNacional: unArtista conTarifaArtista: unaTarifa .
	^newAlgoTek.

]

{ #category : #'costo de entrada' }
AlgoTek >> costoEntradaPara: unEvento enUbicacion: unaUbicacion pagandoCon: metodoDePago [
	| evento costoAPagar |
	evento := eventos at: unEvento.
	costoAPagar := evento reservarEntradaEnUbicacion: unaUbicacion pagandoCon: metodoDePago.
	^costoAPagar.
]

{ #category : #'costo de entrada' }
AlgoTek >> entradaMasBarataPara: unEvento pagandoCon: metodoDePago [
	| evento |
	evento := eventos at: unEvento.
	^evento entradaMasBarataPagandoCon: metodoDePago.
]

{ #category : #initialization }
AlgoTek >> iniciarConEvento: unEvento conArtista: unArtista [
	| evento |
	evento:=Evento new iniciarConArtista: unArtista  .
	eventos at: unEvento put:evento.
	self
]

{ #category : #initialization }
AlgoTek >> iniciarConEvento: unEvento conArtistaInternacional: unArtista conTarifaArtista: unaTarifa [

	| artista |
	artista := ArtistaInternacional new iniciarConTarifa: unaTarifa.
	self iniciarConEvento: unEvento conArtista: artista
]

{ #category : #initialization }
AlgoTek >> iniciarConEvento: unEvento conArtistaNacional: unArtista conTarifaArtista: unaTarifa [

	| artista |
	artista := ArtistaNacional new iniciarConTarifa: unaTarifa.
	self iniciarConEvento: unEvento conArtista: artista
]

{ #category : #initialization }
AlgoTek >> initialize [ 
	super initialize.
	eventos := Dictionary new.
]

{ #category : #'registro de ubicaciones' }
AlgoTek >> paraEvento: unEvento registrarUbicacionCampo: nombreUbicacion tarifa: unaTarifa [
	| evento ubicacion |
	evento := eventos at: unEvento.
	ubicacion  := Campo new iniciarConTarifa: unaTarifa .
	evento registrarUbicacion: ubicacion conID: nombreUbicacion.
	
]

{ #category : #'manejo de eventos' }
AlgoTek >> paraEvento: unEvento registrarUbicacionPlateaPreferencial: unaUbicacion tarifa: unaTarifa [ 
	|evento ubicacion |
	evento:= eventos at: unEvento.
	ubicacion := PlateaPreferencial new iniciarConTarifa: unaTarifa conIdentificador: unaUbicacion.
	evento registrarUbicacion: ubicacion conID: unaUbicacion.
]

{ #category : #'registro de ubicaciones' }
AlgoTek >> paraEvento: unEvento registrarUbicacionViP: unaUbicacion tarifa: unaTarifa lugaresDisponibles: lugaresDisponibles [
|evento ubicacion |
	evento:= eventos at: unEvento.
	ubicacion := VIP new iniciarConTarifa: unaTarifa conLugaresDisponibles: lugaresDisponibles.
	evento registrarUbicacion: ubicacion  conID: unaUbicacion.
]
