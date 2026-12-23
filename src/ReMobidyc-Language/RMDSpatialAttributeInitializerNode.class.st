Class {
	#name : 'RMDSpatialAttributeInitializerNode',
	#superclass : 'RMDAbstractAttributeInitializerNode',
	#instVars : [
		'patchInitializer',
		'values',
		'unit',
		'xDivisions',
		'yDivisions'
	],
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'testing' }
RMDSpatialAttributeInitializerNode class >> isAbstract [

	^ self == RMDSpatialAttributeInitializerNode
]

{ #category : 'comparing' }
RMDSpatialAttributeInitializerNode >> = anObject [

	^ super = anObject and: [
			  unit = anObject unit and: [
				  values = anObject values and: [ xDivisions = anObject xDivisions and: [ yDivisions = anObject yDivisions ] ] ] ]
]

{ #category : 'enumerating' }
RMDSpatialAttributeInitializerNode >> childrenDo: aBlock [

	
]

{ #category : 'enumerating' }
RMDSpatialAttributeInitializerNode >> childrenTransform: aBlock [

	
]

{ #category : 'comparing' }
RMDSpatialAttributeInitializerNode >> hash [

	^ (((super hash bitXor: values hash) bitXor: unit hash) bitXor: xDivisions hash) bitXor: yDivisions hash
]

{ #category : 'printing' }
RMDSpatialAttributeInitializerNode >> isSpatialAttributeInitializerNode [

	^ true
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> patchInitializer [

	^ patchInitializer
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> patchInitializer: aRMDPatchInitializerNode [

	patchInitializer := aRMDPatchInitializerNode
]

{ #category : 'copying' }
RMDSpatialAttributeInitializerNode >> postCopy [

	values := values copy
]

{ #category : 'printing' }
RMDSpatialAttributeInitializerNode >> printShortOn: aStream [

	aStream
		nextPutAll: 'Spatial attribute initializer of ';
		nextPutAll: self identifier
]

{ #category : 'rewriting' }
RMDSpatialAttributeInitializerNode >> replaceChildren: aDictionary [

	aDictionary at: identifier ifPresent: [ :node | identifier := node copy ]
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> unit [

	^ unit
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> unit: aRMDUnit [

	unit := aRMDUnit
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> values [

	^ values
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> values: anArrayOfNumber [

	values := anArrayOfNumber
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> xDivisions [

	^ xDivisions
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> xDivisions: anInteger [

	xDivisions := anInteger
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> yDivisions [

	^ yDivisions
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> yDivisions: anInteger [

	yDivisions := anInteger
]
