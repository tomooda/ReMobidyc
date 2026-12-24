Class {
	#name : 'RMD3dPatchInitializerNode',
	#superclass : 'RMDPatchInitializerNode',
	#instVars : [
		'zDivisions',
		'domain',
		'patchVerticalLength'
	],
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'instance creation' }
RMD3dPatchInitializerNode class >> connectivity: anInteger1 xDivisions: anInteger2 yDivisions: anInteger3 zDivisions: anInteger4 domain: aSymbol length: aRMDExpression1 verticalLength: aRMDExpression2 patchAttributeInitializers: anArrayOfRMDSimulationPatchAttributeDefinitions utilityDefinitions: aRMDUtilityDefinitionNode [

	^ self new
		  connectivity: anInteger1;
		  xDivisions: anInteger2;
		  yDivisions: anInteger3;
		  zDivisions: anInteger4;
		  size: aRMDExpression1;
		  patchVerticalLength: aRMDExpression2;
		  domain: aSymbol asSymbol;
		  attributeInitializers: anArrayOfRMDSimulationPatchAttributeDefinitions;
		  utilityDefinitions: aRMDUtilityDefinitionNode;
		  yourself
]

{ #category : 'instance creation' }
RMD3dPatchInitializerNode class >> empty [

	^ self
		  connectivity: 6
		  xDivisions: 1
		  yDivisions: 1
		  zDivisions: 1
		  domain: #aquatic
		  length: '1 [m]' asRMDExpression
		  verticalLength: '1[m]' asRMDExpression
		  patchAttributeInitializers: Array new
		  utilityDefinitions: Array new
]

{ #category : 'defaults' }
RMD3dPatchInitializerNode >> defaultConnectivity [

	^ 6
]

{ #category : 'defaults' }
RMD3dPatchInitializerNode >> defaultDomain [

	^ #aquatic
]

{ #category : 'accessing' }
RMD3dPatchInitializerNode >> domain [

	^ domain
]

{ #category : 'accessing' }
RMD3dPatchInitializerNode >> domain: aSymbol [

	domain := aSymbol asSymbol
]

{ #category : 'accessing' }
RMD3dPatchInitializerNode >> patchVerticalLength [

	^ patchVerticalLength
]

{ #category : 'accessing' }
RMD3dPatchInitializerNode >> patchVerticalLength: aRMDExpressionNode [

	patchVerticalLength := aRMDExpressionNode
]

{ #category : 'printing' }
RMD3dPatchInitializerNode >> printOn: aStream [

	connectivity printOn: aStream.
	aStream nextPutAll: '-way '.
	xDivisions printOn: aStream.
	aStream nextPutAll: ' x '.
	yDivisions printOn: aStream.
	aStream nextPutAll: ' x '.
	zDivisions printOn: aStream.
	aStream
		space;
		nextPutAll: domain;
		nextPutAll: ' Patch, each '.
	size printOn: aStream.
	aStream nextPutAll: ' x '.
	patchVerticalLength printOn: aStream.
	attributeInitializers ifNotEmpty: [
			aStream
				nextPutAll: ' with';
				nextPut: Character cr.
			attributeInitializers
				do: [ :init |
						aStream nextPutAll: '    '.
						init printOn: aStream ]
				separatedBy: [ aStream nextPut: Character cr ] ].
	utilityDefinitions ifNotEmpty: [
			aStream
				nextPut: Character cr;
				nextPutAll: 'where';
				nextPut: Character cr.
			utilityDefinitions
				do: [ :def |
						aStream nextPutAll: '    '.
						def printOn: aStream ]
				separatedBy: [ aStream nextPut: Character cr ] ]
]

{ #category : 'printing' }
RMD3dPatchInitializerNode >> printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection [

	| start |
	start := aStream position + 1.
	connectivity printOn: aStream.
	aStream nextPutAll: '-way '.
	xDivisions printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection.
	aStream nextPutAll: ' x '.
	yDivisions printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection.
	aStream nextPutAll: ' x '.
	zDivisions printOn: aStream.
	aStream
		space;
		nextPutAll: domain;
		nextPutAll: ' Patch, each '.
	size printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection.
	aStream nextPutAll: ' x '.
	patchVerticalLength printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection.
	attributeInitializers ifNotEmpty: [
			aStream
				nextPutAll: ' with';
				nextPut: Character cr.
			attributeInitializers
				do: [ :init |
						aStream nextPutAll: '    '.
						init printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection ]
				separatedBy: [ aStream nextPut: Character cr ] ].
	utilityDefinitions ifNotEmpty: [
			aStream
				nextPut: Character cr;
				nextPutAll: 'where';
				nextPut: Character cr.
			utilityDefinitions
				do: [ :def |
						aStream nextPutAll: '    '.
						def printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection ]
				separatedBy: [ aStream nextPut: Character cr ] ].
	(aCollectionOfRMDSyntaxNode includes: self) ifTrue: [ aCollection add: (start to: aStream position) ]
]

{ #category : 'accessing' }
RMD3dPatchInitializerNode >> spaceModel [

	^ RMD3d6waysAquaticSpaceModel
		  cuboidPatches: self xDivisions
		  by: self yDivisions
		  by: self zDivisions
		  length: self length
		  unit: self size unit
		  depth: self patchVerticalLength numeric
		  unit: self patchVerticalLength unit
]

{ #category : 'accessing' }
RMD3dPatchInitializerNode >> zDivisions [

	^ zDivisions
]

{ #category : 'accessing' }
RMD3dPatchInitializerNode >> zDivisions: anInteger [

	zDivisions := anInteger
]
