Class {
	#name : #TP1CasosDeUsoTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
TP1CasosDeUsoTest >> test01ConsultarEntradaMasBarataNoReservaUbicaciones [
	| costoAPagar costoEsperado algoTek evento efectivo ubicacionElegida |
	
	"Arrange"
	evento := 'The Eras Tour, en River'.
	ubicacionElegida:= 'Karma is my Boyfriend'.
	efectivo := Efectivo new.
	algoTek := AlgoTek registrarEvento: evento deArtistaInternacional: 'Taylor Swift' conTarifaArtista: 200.
	algoTek paraEvento: evento registrarUbicacionViP: ubicacionElegida  tarifa: 100 lugaresDisponibles: 1.

	"Act"	
	"Consultar por la entrada mas barata no reserva lugares"
	algoTek entradaMasBarataPara: evento pagandoCon: efectivo.

	"Al ser un artista internacional, el impuesto 'al disfrute'"
	costoEsperado := (200 * 2) / 5 + 1000.
	"la tarifa se va encareciendo a medida que se van ocupando los lugares"
	costoEsperado := costoEsperado + (100 / 1).
	"Assert"
	costoAPagar := algoTek costoEntradaPara: evento enUbicacion: ubicacionElegida pagandoCon: efectivo.
	self assert: costoAPagar  closeTo: costoEsperado   precision: 0.0001
	
]

{ #category : #tests }
TP1CasosDeUsoTest >> test02UnaUbicacionVIPSinLugaresDisponiblesNoPuedeSerReservada [
	| algoTek evento efectivo ubicacionElegida |
	
	"Arrange"
	evento := 'The Eras Tour, en River'.
	ubicacionElegida:= 'Karma is my Boyfriend'.
	efectivo := Efectivo new.
	algoTek := AlgoTek registrarEvento: evento deArtistaInternacional: 'Taylor Swift' conTarifaArtista: 200.
	algoTek paraEvento: evento registrarUbicacionViP: ubicacionElegida  tarifa: 100 lugaresDisponibles: 1.

	"Act"	
	"Ya se saco esta el 'Karma is my Boyfriend', por lo tanto se reduce el lugar disponible"
	algoTek costoEntradaPara: evento enUbicacion: ubicacionElegida pagandoCon: efectivo.
	"Assert"
	"Intentar sacar 'Karma is my Boyfriend' una vez mas deberia resultar en un error"
	self should: [ algoTek costoEntradaPara: evento enUbicacion: ubicacionElegida pagandoCon: efectivo. ] raise: NoHayLugarDisponible.
	
]

{ #category : #tests }
TP1CasosDeUsoTest >> test03ConsultarEntradaMasBarataIgnoraUbicacionesConLugaresAgotados [
	| algoTek evento efectivo ubicacionElegida costoEsperado costoObtenido|
	
	"Arrange"

	evento := 'The Eras Tour, en River'.
	ubicacionElegida:= 'Karma is my Boyfriend'.
	efectivo := Efectivo new.
	algoTek := AlgoTek registrarEvento: evento deArtistaInternacional: 'Taylor Swift' conTarifaArtista: 200.
	algoTek paraEvento: evento registrarUbicacionViP: ubicacionElegida  tarifa: 100 lugaresDisponibles: 1.
	algoTek paraEvento: evento registrarUbicacionViP: 'Campo General' tarifa: 200 lugaresDisponibles: 1.
	costoEsperado :=(200 * 2) / 5 + 1000.
	costoEsperado := costoEsperado + 200.
	"Act"	
	"Ya se saco esta el 'Karma is my Boyfriend', por lo tanto se reduce el lugar disponible"
	algoTek costoEntradaPara: evento enUbicacion: ubicacionElegida pagandoCon: efectivo.
	costoObtenido :=algoTek entradaMasBarataPara: evento  pagandoCon: efectivo .
	"Assert"
	"Consultar la entrada mas barata no deberia considerar Karma is my Boyfriend dado que no le quedan lugares disponibles"
	self assert: [  costoObtenido  = costoEsperado ].
	
]
