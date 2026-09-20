Class {
	#name : #AlgoTek,
	#superclass : #Object,
	#instVars : [
		'eventos'
	],
	#classInstVars : [
		'deArtistaNacional'
	],
	#category : #TP1
}

{ #category : #'as yet unclassified' }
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
	costoAPagar := evento costoDeEntradaEnUbicacion: unaUbicacion pagandoCon: metodoDePago.
	^costoAPagar.
]

{ #category : #'costo de entrada' }
AlgoTek >> entradaMasBarataPara: unEvento pagandoCon: metodoDePago [
	| evento |
	evento := eventos at: unEvento.
	^evento entradaMasBarataPagandoCon: metodoDePago.
]

{ #category : #intialization }
AlgoTek >> iniciarConEvento: unEvento conArtista: unArtista [
	| evento |
	evento:=Evento new iniciarConArtista: unArtista  .
	eventos at: unEvento put:evento.
	^self
]

{ #category : #intialization }
AlgoTek >> iniciarConEvento: unEvento conArtistaInternacional: unArtista conTarifaArtista: unaTarifa [ 
	| artista |
	artista:= ArtistaInternacional new iniciarConNombre: unArtista conTarifa: unaTarifa.
	^ self iniciarConEvento: unEvento  conArtista: artista.
	
]

{ #category : #initialization }
AlgoTek >> iniciarConEvento: unEvento conArtistaNacional: unArtista conTarifaArtista: unaTarifa [
	|artista |
	artista:= ArtistaNacional new iniciarConNombre: unArtista conTarifa: unaTarifa.
	^ self iniciarConEvento: unEvento  conArtista: artista.
]

{ #category : #initialization }
AlgoTek >> initialize [ 
	super initialize.
	eventos := Dictionary new.
]

{ #category : #'registro de ubicaciones' }
AlgoTek >> paraEvento: unEvento registrarUbicacionCampo: unaUbicacion tarifa: unaTarifa [
	| evento |
	evento := eventos at: unEvento.
	evento registrarUbicacionCampo: unaUbicacion  tarifa: unaTarifa.
]

{ #category : #'Manejo de eventos' }
AlgoTek >> paraEvento: unEvento registrarUbicacionPlateaPreferencial: unaUbicacion tarifa: unaTarifa [ 
	|evento|
	evento:= eventos at: unEvento.
	evento registrarUbicacionPlateaPreferencial: unaUbicacion tarifa: unaTarifa.
]

{ #category : #'registro de ubicaciones' }
AlgoTek >> paraEvento: unEvento registrarUbicacionViP: unaUbicacion tarifa: unaTarifa lugaresDisponibles: lugaresDisponibles [
|evento|
	evento:= eventos at: unEvento.
	evento registrarUbicacionViP: unaUbicacion tarifa: unaTarifa lugaresDisponibles: lugaresDisponibles.
]
