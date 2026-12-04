Class {
	#name : 'RMDSpaceModel',
	#superclass : 'Object',
	#instVars : [
		'patchLength',
		'patchLengthUnit',
		'xDivisions',
		'yDivisions',
		'patchMemorySize',
		'xStep',
		'yStep',
		'spatialAttributeDeclarations'
	],
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

{ #category : 'testing' }
RMDSpaceModel class >> isAbstract [

	^ self == RMDSpaceModel
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> centerXFromPatchOffset: anInteger [

	^ (self xIndexFromPatchOffset: anInteger) asFloat - 0.5 * patchLength
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> centerYFromPatchOffset: anInteger [

	^ (self yIndexFromPatchOffset: anInteger) asFloat - 0.5 * patchLength
]

{ #category : 'operations-geometry' }
RMDSpaceModel >> confineAnimats: aRMDSimulationModel memory: aRMDMemory [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> dimension [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> directionOfPatchOffset: anInteger fromIndividual: anotherInteger definition: aRMDAnimatDefinitionNode memory: aRMDMemory [

	| x y |
	x := (self centerXFromPatchOffset: anInteger)
	     - (aRMDMemory at: anotherInteger + (aRMDAnimatDefinitionNode offsetAt: 'x' ifAbsent: [ ])).
	y := (self centerYFromPatchOffset: anInteger)
	     - (aRMDMemory at: anotherInteger + (aRMDAnimatDefinitionNode offsetAt: 'y' ifAbsent: [ ])).
	^ (x isZero and: [ y isZero ])
		  ifTrue: [ nil ]
		  ifFalse: [ (x @ y) theta ]
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> east [

	^ patchLength * xDivisions
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> eastOfPatchOffset: anInteger do: aBlock [

	(self xIndexFromPatchOffset: anInteger) < xDivisions ifTrue: [ aBlock value: anInteger + xStep ]
]

{ #category : 'enumerating-geometry' }
RMDSpaceModel >> fromIndividual: anInteger definition: aRMDAnimatDefinitionNode memory: aRMDMemory withinRadius: range patchOffsetsDo: aBlock [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> geometryFromPatchOffset: anInteger [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> geometryOfWorld [

	^ self subclassResponsibility
]

{ #category : 'initialization' }
RMDSpaceModel >> initialize [

	super initialize.
	xDivisions := 1.
	yDivisions := 1.
	patchMemorySize := 1.
	xStep := 1.
	yStep := 1.
	patchLength := 1.0
]

{ #category : 'testing' }
RMDSpaceModel >> is2dSpace [

	^ false
]

{ #category : 'testing' }
RMDSpaceModel >> is3dSpace [

	^ false
]

{ #category : 'enumerating-structure' }
RMDSpaceModel >> neighborsFromPatchOffset: anInteger do: aBlock [

	| argumentCount |
	argumentCount := aBlock argumentCount.
	argumentCount = 1 ifTrue: [ ^ self neighborsFromPatchOffset: anInteger patchOffsetsDo: aBlock ].
	argumentCount = 2 ifTrue: [ ^ self neighborsFromPatchOffset: anInteger patchOffsetsAndVectorsDo: aBlock ]
]

{ #category : 'enumerating-structure' }
RMDSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsAndVectorsDo: aBlock [

	^ self subclassResponsibility
]

{ #category : 'enumerating-structure' }
RMDSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsDo: aBlock [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> north [

	^ patchLength * yDivisions
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> northOfPatchOffset: anInteger do: aBlock [

	(self yIndexFromPatchOffset: anInteger) < yDivisions ifTrue: [ aBlock value: anInteger + yStep ]
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> numberOfPatches [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> patchArea [

	^ patchLength squared
]

{ #category : 'enumerating-geometry' }
RMDSpaceModel >> patchInfoFromPatchOffset: anInteger do: aBlock [

	^ self subclassResponsibility
]

{ #category : 'enumerating-geometry' }
RMDSpaceModel >> patchInfoKeysDo: aBlock [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> patchLength [

	^ patchLength
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> patchLength: aNumber [

	patchLength := aNumber
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> patchLengthUnit [

	^ patchLengthUnit
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> patchLengthUnit: aRMDUnit [

	patchLengthUnit := aRMDUnit
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> patchMemorySize [

	^ patchMemorySize
]

{ #category : 'accessing-memory' }
RMDSpaceModel >> patchMemorySize: aNumber [

	patchMemorySize := aNumber max: 1.
	self updateMemorySteps
]

{ #category : 'accessing-memory' }
RMDSpaceModel >> patchOffsetAtIndividual: anInteger definition: aRMDAgentDefinitionNode memory: aRMDMemory [

	^ self subclassResponsibility
]

{ #category : 'enumerating-memory' }
RMDSpaceModel >> patchOffsetsDo: aBlock [

	0 to: self totalMemorySize - 1 by: patchMemorySize do: aBlock
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> patchSize [

	^ self subclassResponsibility
]

{ #category : 'operations-animat' }
RMDSpaceModel >> randomPlaceIndividual: anInteger definition: aRMDAnimatDefinition interpreter: aRMDInterpreter [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> south [

	^ 0.0
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> southOfPatchOffset: anInteger do: aBlock [

	(self yIndexFromPatchOffset: anInteger) > 1 ifTrue: [ aBlock value: anInteger - yStep ]
]

{ #category : 'accessing-modeling' }
RMDSpaceModel >> spatialAttributeDeclarations [

	^ {
		  (RMDAttributeDeclarationNode identifier: 'x' unit: patchLengthUnit).
		  (RMDAttributeDeclarationNode identifier: 'y' unit: patchLengthUnit) }
]

{ #category : 'accessing-memory' }
RMDSpaceModel >> totalMemorySize [

	^ self subclassResponsibility
]

{ #category : 'updating' }
RMDSpaceModel >> updateMemorySteps [

	xStep := patchMemorySize.
	yStep := xStep * xDivisions
]

{ #category : 'class access' }
RMDSpaceModel >> visualizerClass [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> west [

	^ 0.0
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> westOfPatchOffset: anInteger do: aBlock [

	(self xIndexFromPatchOffset: anInteger) > 1 ifTrue: [ aBlock value: anInteger - xStep ]
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> worldSize [

	^ self patchSize * self numberOfPatches
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> xDivisions [

	^ xDivisions
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> xDivisions: anInteger [

	xDivisions := anInteger
]

{ #category : 'accessing-memory' }
RMDSpaceModel >> xIndexFromPatchOffset: anInteger [

	^ self subclassResponsibility 
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> xIndexFromX: aNumber [

	^ aNumber // patchLength + 1
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> yDivisions [

	^ yDivisions
]

{ #category : 'accessing-structure' }
RMDSpaceModel >> yDivisions: anInteger [

	yDivisions := anInteger
]

{ #category : 'accessing-memory' }
RMDSpaceModel >> yIndexFromPatchOffset: anInteger [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDSpaceModel >> yIndexFromY: aNumber [

	^ aNumber // patchLength + 1
]
