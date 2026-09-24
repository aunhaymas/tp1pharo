Class {
	#name : #CampoTest,
	#superclass : #TestCase,
	#category : #'TP1-Casos-de-Uso'
}

{ #category : #tests }
CampoTest >> testUnCampoRecienCreadoTieneLugarDisponible [

	| campo |
	campo := Campo new iniciarConTarifa: 0.
	self assert: campo hayLugarDisponible equals: true
]

{ #category : #tests }
CampoTest >> testUnCampoTieneElSiguienteCosto [
	| campo |
	campo := Campo new iniciarConTarifa: 27.
	self assert: campo costo equals: 27.
]
