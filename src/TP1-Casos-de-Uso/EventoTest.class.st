Class {
	#name : #EventoTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
EventoTest >> testCalcularCostoDeUnaEntradaAplicaElDescuentoDelMedioDePago [
	| evento artista tarjeta costoEsperado |
	artista := ArtistaNacional conTarifa: 100.
	tarjeta := Tarjeta conNombre: 'Patagonia'.
	evento := Evento conArtista: artista.

	evento registrarUbicacion: (Campo conTarifa: 50) conID: 'Campo'.
	costoEsperado := (100 log + 50) * 0.8.
	self assert: (evento costoDeEntradaEnUbicacion: 'Campo' pagandoCon: tarjeta)
		closeTo: costoEsperado
		precision: 0.001.
]

{ #category : #tests }
EventoTest >> testCalcularCostoDeUnaEntradaSumaElCostoDelArtistaYDeLaUbicacionYAplicaElDescuento [
	| evento artista efectivo costoEsperado |
	artista := ArtistaNacional conTarifa: 100.
	efectivo := Efectivo new.
	evento := Evento conArtista: artista.
	
	evento registrarUbicacion: (Campo conTarifa: 50) conID: 'Campo'.
	costoEsperado := 100 log + 50.
	
	self assert: (evento costoDeEntradaEnUbicacion: 'Campo' pagandoCon: efectivo)
		closeTo: costoEsperado
		precision: 0.0001.
]

{ #category : #tests }
EventoTest >> testEntradaMasBarataConTodasLasUbicacionesAgotadasLanzaNoHayEntradasDisponibles [
    | evento artista efectivo ubicacion |
    
    artista := ArtistaNacional conTarifa: 1.
    efectivo := Efectivo new.
    evento := Evento conArtista: artista.
	ubicacion:= VIP conTarifa: 2 conLugaresDisponibles: 0.
    evento registrarUbicacion: ubicacion  conID: 'VIP1'.
ubicacion:= VIP conTarifa: 3 conLugaresDisponibles: 0.
	evento registrarUbicacion: ubicacion conID: 'VIP2'.
    
    self should: [
        evento entradaMasBarataPagandoCon: efectivo
    ] raise: NoHayEntradasDisponibles.
]

{ #category : #tests }
EventoTest >> testEntradaMasBarataDevuelveElMenorCostoEntreLasUbicacionesDisponibles [
	| evento artista efectivo costoEsperado |
	
	artista := ArtistaNacional conTarifa: 100.
	efectivo := Efectivo new.
	evento := Evento conArtista: artista.
	evento registrarUbicacion: (Campo conTarifa: 500) conID: 'Campo1'.
	evento registrarUbicacion: (Campo conTarifa: 100) conID: 'Campo2'.
	evento registrarUbicacion: (Campo conTarifa: 300) conID: 'Campo3'.

	
	costoEsperado := 100 log + 100.
	
	self assert: (evento entradaMasBarataPagandoCon: efectivo)
		closeTo: costoEsperado
		precision: 0.0001.
]

{ #category : #tests }
EventoTest >> testEntradaMasBarataIgnoraLasUbicacionesSinLugaresDisponibles [
	| evento artista efectivo costoEsperado |
	
	artista := ArtistaNacional conTarifa: 100.
	efectivo := Efectivo new.
	evento := Evento conArtista: artista.
	evento registrarUbicacion: (Campo conTarifa: 100) conID: 'Campo'.
	"No deberia tomarse en cuenta, dado que no tiene lugares disponibles"
	evento registrarUbicacion: (VIP conTarifa: 0 conLugaresDisponibles: 0) conID: 'VIP'.
	
	costoEsperado := 100 log + 100.
	
	self assert: (evento entradaMasBarataPagandoCon: efectivo)
		closeTo: costoEsperado
		precision: 0.0001.
]

{ #category : #tests }
EventoTest >> testEntradaMasBarataNoReservaLaUbicacionSeleccionada [
	| evento artista efectivo |
	
	artista := ArtistaNacional conTarifa: 100.
	efectivo := Efectivo new.
	evento := Evento conArtista: artista.
	evento registrarUbicacion: (VIP conTarifa: 10000 conLugaresDisponibles: 2)  conID: 'VIP2'.
	evento registrarUbicacion: (VIP conTarifa: 100 conLugaresDisponibles: 1)  conID: 'VIP-barata'.
	evento entradaMasBarataPagandoCon: efectivo.
	evento entradaMasBarataPagandoCon: efectivo.	
	
	self assert: (evento entradaMasBarataPagandoCon: efectivo)
		closeTo: 100 log + 100
		precision: 0.0001.
]

{ #category : #tests }
EventoTest >> testEntradaMasBarataSinUbicacionesLanzaNoHayEntradasDisponibles [
    | evento artista efectivo |
    
    artista := ArtistaNacional conTarifa: 0.
    efectivo := Efectivo new.
    evento := Evento conArtista: artista.
    
    self should: [
        evento entradaMasBarataPagandoCon: efectivo
    ] raise: NoHayEntradasDisponibles.
]

{ #category : #tests }
EventoTest >> testIntentarCalcularCostoDeUnaUbicacionNoRegistradaLanzaUbicacionNoRegistrada [

	| evento artista efectivo |
	artista := ArtistaNacional conTarifa: 0.
	efectivo := Efectivo new.
	evento := Evento conArtista: artista.

	self
		should: [
		evento costoDeEntradaEnUbicacion: 'Campo' pagandoCon: efectivo ]
		raise: UbicacionNoRegistrada
]

{ #category : #tests }
EventoTest >> testReservarUnaEntradaDevuelveSuCostoYReservaLaUbicacion [
	| evento artista efectivo costoEsperado costoVip |
	artista := ArtistaNacional conTarifa: 100.
	efectivo := Efectivo new.
	evento := Evento conArtista: artista.
	

	evento registrarUbicacion: (VIP conTarifa: 100 conLugaresDisponibles: 2) conID: 'VIP'.
	costoVip:= 100/2.
	costoEsperado := 100 log + costoVip.
	
	self assert: (evento reservarEntradaEnUbicacion: 'VIP' pagandoCon: efectivo)
		closeTo: costoEsperado
		precision: 0.0001.

	costoVip:= 100/1.
	costoEsperado := 100 log + costoVip.
	
	self assert: (evento reservarEntradaEnUbicacion: 'VIP' pagandoCon: efectivo)
		closeTo: costoEsperado
		precision: 0.0001.
]

{ #category : #tests }
EventoTest >> testReservarUnaEntradaEnUnaUbicacionAgotadaLanzaNoHayLugarDisponible [
	| evento artista efectivo |
	artista := ArtistaNacional conTarifa: 0.
	efectivo := Efectivo new.
	evento := Evento conArtista: artista.
	evento registrarUbicacion: (VIP conTarifa: 1 conLugaresDisponibles: 0) conID: 'VIP'.
	
	self should: [
		evento reservarEntradaEnUbicacion: 'VIP' pagandoCon: efectivo
	] raise: NoHayLugarDisponible.
]
