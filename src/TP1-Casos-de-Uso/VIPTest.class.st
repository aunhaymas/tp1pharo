Class {
	#name : #VIPTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
VIPTest >> testCalcularCostoDeUnVIPConLugaresDisponiblesDevuelveLaTarifaDivididaPorLosLugaresDisponibles [
   | vip |
   vip := VIP new iniciarConTarifa: 10 conLugaresDisponibles: 2.
   self assert: vip costo equals: 5.

	
]

{ #category : #tests }
VIPTest >> testCalcularCostoDeUnVIPSinLugaresDisponiblesLanzaZeroDivide [
    | vip |
    vip := VIP new iniciarConTarifa: 1 conLugaresDisponibles: 0.

    self should: [ vip costo ] raise: ZeroDivide.
]

{ #category : #tests }
VIPTest >> testReservarDeUnVIPConLugaresDisponible [
    | vip |
    vip := VIP new iniciarConTarifa: 1 conLugaresDisponibles: 1.

	self shouldnt: [ vip reservar ] raise: NoHayLugarDisponible.
]

{ #category : #tests }
VIPTest >> testReservarDeUnVIPSinLugaresDisponiblesLanzaNoHayLugarDisponible [
    | vip |
    vip := VIP new iniciarConTarifa: 1 conLugaresDisponibles: 0.

    self should: [ vip reservar ] raise: NoHayLugarDisponible .
]

{ #category : #tests }
VIPTest >> testReservarUnaEntradaEnUnVIPDisminuyeLaCantidadDeLugaresDisponibles [
    |vip |
    vip := VIP new iniciarConTarifa: 0 conLugaresDisponibles: 2.

    vip reservar.
    self assert: vip hayLugarDisponible equals: true.

    vip reservar.
    self assert: vip hayLugarDisponible equals:false.

]
