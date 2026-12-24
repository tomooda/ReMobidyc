Class {
	#name : 'RMD2dPatchInitializerNode',
	#superclass : 'RMDPatchInitializerNode',
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'instance creation' }
RMD2dPatchInitializerNode class >> connectivity: anInteger1 xDivisions: anInteger2 yDivisions: anInteger3 length: aRMDExpression patchAttributeInitializers: anArrayOfRMDSimulationPatchAttributeDefinitions utilityDefinitions: aRMDUtilityDefinitionNode [

	^ self new
		  connectivity: anInteger1;
		  xDivisions: anInteger2;
		  yDivisions: anInteger3;
		  size: aRMDExpression;
		  attributeInitializers: anArrayOfRMDSimulationPatchAttributeDefinitions;
		  utilityDefinitions: aRMDUtilityDefinitionNode;
		  yourself
]

{ #category : 'instance creation' }
RMD2dPatchInitializerNode class >> empty [

	^ self
		  connectivity: 4
		  xDivisions: 1
		  yDivisions: 1
		  length: '1 [m]' asRMDExpression
		  patchAttributeInitializers: Array new
		  utilityDefinitions: Array new
]

{ #category : 'typical instances' }
RMD2dPatchInitializerNode class >> grassInitializer: xDivisions by: yDivisions of: lengthString grass: minString to: maxString [

	<script: '(RMD2dPatchInitializerNode grassInitializer: 10 by: 10 of: ''1[km]'' grass: ''5000[kcal]'' to: ''10000[kcal]'') inspect'>
	^ RMDGrammar current patchInitializer end parse: (String streamContents: [ :stream |
				   stream nextPutAll: '4-way '.
				   xDivisions printOn: stream.
				   stream nextPutAll: 'x'.
				   yDivisions printOn: stream.
				   stream
					   nextPutAll: ' of ';
					   nextPutAll: lengthString;
					   nextPutAll: ' Patch with';
					   cr;
					   nextPutAll: '    grass = uniform ';
					   nextPutAll: minString;
					   nextPutAll: ' to ';
					   nextPutAll: maxString ])
]

{ #category : 'defaults' }
RMD2dPatchInitializerNode >> defaultConnectivity [

	^ 4
]

{ #category : 'printing' }
RMD2dPatchInitializerNode >> printOn: aStream [

	connectivity printOn: aStream.
	aStream nextPutAll: '-way '.
	xDivisions printOn: aStream.
	aStream nextPutAll: ' x '.
	yDivisions printOn: aStream.
	aStream nextPutAll: ' Patch, each '.
	size printOn: aStream.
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
RMD2dPatchInitializerNode >> printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection [

	| start |
	start := aStream position + 1.
	connectivity printOn: aStream.
	aStream nextPutAll: '-way '.
	xDivisions printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection.
	aStream nextPutAll: ' x '.
	yDivisions printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection.
	aStream nextPutAll: ' Patch, each '.
	size printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection.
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
RMD2dPatchInitializerNode >> spaceModel [

	connectivity = 8 ifTrue: [
			^ RMD2d8waysSpaceModel
				  squarePatches: self xDivisions
				  by: self yDivisions
				  length: self length
				  unit: self size unit ].
	^ RMD2d4waysSpaceModel
		  squarePatches: self xDivisions
		  by: self yDivisions
		  length: self length
		  unit: self size unit
]
