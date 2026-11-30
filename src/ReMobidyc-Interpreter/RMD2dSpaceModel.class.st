Class {
	#name : 'RMD2dSpaceModel',
	#superclass : 'RMDSpaceModel',
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

{ #category : 'instance creation' }
RMD2dSpaceModel class >> squarePatches: xDivisions by: yDivisions length: patchLength numAttributes: patchSize [

	^ self new
		  patchLength: patchLength;
		  xDivisions: xDivisions;
		  yDivisions: yDivisions;
		  patchMemorySize: patchSize;
		  yourself
]

{ #category : 'accessing-geometry' }
RMD2dSpaceModel >> dimension [

	^ RMDType area
]

{ #category : 'accessing-structure' }
RMD2dSpaceModel >> eastOfPatchOffset: anInteger do: aBlock [

	(self xIndexFromPatchOffset: anInteger) < xDivisions ifTrue: [ aBlock value: anInteger + xStep ]
]

{ #category : 'enumerating-geometry' }
RMD2dSpaceModel >> fromIndividual: anInteger definition: aRMDAnimatDefinitionNode memory: aRMDMemory withinRadius: aNumber patchOffsetsDo: aBlock [

	| x y d2 |
	x := aRMDMemory at: anInteger + (aRMDAnimatDefinitionNode offsetAt: 'x' ifAbsent: [ ]).
	y := aRMDMemory at: anInteger + (aRMDAnimatDefinitionNode offsetAt: 'y' ifAbsent: [ ]).
	d2 := aNumber squared.
	((self xIndexFromX: x - aNumber) max: 1) to: ((self xIndexFromX: x + aNumber) min: xDivisions) do: [ :xIndex |
			| x1 x2 dx dy |
			x1 := xIndex * patchLength.
			x2 := x1 - patchLength.
			dx := (x1 - x) abs min: (x2 - x) abs.
			dy := (d2 - dx squared) sqrt.
			((self yIndexFromY: y - dy) max: 1) to: ((self yIndexFromY: y + dy) min: yDivisions) do: [ :yIndex |
			aBlock value: (self patchOffsetFromXIndex: xIndex yIndex: yIndex) ] ]
]

{ #category : 'accessing-geometry' }
RMD2dSpaceModel >> geometryFromPatchOffset: anInteger [

	^ Rectangle center: (self centerXFromPatchOffset: anInteger) @ (self centerYFromPatchOffset: anInteger) extent: patchLength @ patchLength
]

{ #category : 'accessing-geometry' }
RMD2dSpaceModel >> geometryOfWorld [

	^ Rectangle origin: self west @ self south corner: self east @ self north
]

{ #category : 'testing' }
RMD2dSpaceModel >> is2dSpace [

	^ true
]

{ #category : 'enumerating-structure' }
RMD2dSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsAndVectorsDo: aBlock [

	self eastOfPatchOffset: anInteger do: [ :east |
			aBlock value: east value: {
					patchLength.
					0.0 } ].
	self northOfPatchOffset: anInteger do: [ :north |
			aBlock value: north value: {
					0.0.
					patchLength } ].
	self westOfPatchOffset: anInteger do: [ :west |
			aBlock value: west value: {
					patchLength negated.
					0.0 } ].
	self southOfPatchOffset: anInteger do: [ :south |
			aBlock value: south value: {
					0.0.
					patchLength negated } ]
]

{ #category : 'enumerating-structure' }
RMD2dSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsDo: aBlock [

	self eastOfPatchOffset: anInteger do: aBlock.
	self northOfPatchOffset: anInteger do: aBlock.
	self eastOfPatchOffset: anInteger do: aBlock.
	self northOfPatchOffset: anInteger do: aBlock
]

{ #category : 'accessing-structure' }
RMD2dSpaceModel >> northOfPatchOffset: anInteger do: aBlock [

	(self yIndexFromPatchOffset: anInteger) < yDivisions ifTrue: [ aBlock value: anInteger + yStep ]
]

{ #category : 'accessing-structure' }
RMD2dSpaceModel >> numberOfPatches [

	^ xDivisions * yDivisions
]

{ #category : 'accessing-geometry' }
RMD2dSpaceModel >> patchInfoFromPatchOffset: anInteger do: aBlock [

	aBlock value: 'center x' value: (self centerXFromPatchOffset: anInteger).
	aBlock value: 'center y' value: (self centerYFromPatchOffset: anInteger)
]

{ #category : 'accessing-geometry' }
RMD2dSpaceModel >> patchInfoKeysDo: aBlock [

	aBlock
		value: 'center x';
		value: 'center y'
]

{ #category : 'accessing-memory' }
RMD2dSpaceModel >> patchOffsetAtIndividual: anInteger definition: aRMDAgentDefinitionNode memory: aRMDMemory [

	| x y |
	x := aRMDMemory at: anInteger + (aRMDAgentDefinitionNode
			      offsetAt: 'x'
			      ifAbsent: [ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'x' agent: nil) ]).
	y := aRMDMemory at: anInteger + (aRMDAgentDefinitionNode
			      offsetAt: 'y'
			      ifAbsent: [ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'y' agent: nil) ]).
	^ self patchOffsetFromX: x y: y
]

{ #category : 'accessing-memory' }
RMD2dSpaceModel >> patchOffsetFromX: aNumber y: anotherNumber [

	^ (aNumber // patchLength min: xDivisions - 1 max: 0) * xStep
	  + ((anotherNumber // patchLength min: yDivisions - 1 max: 0) * yStep)
]

{ #category : 'accessing-memory' }
RMD2dSpaceModel >> patchOffsetFromXIndex: anInteger yIndex: anotherInteger [

	^ (anInteger min: xDivisions max: 1) - 1 * xStep + ((anotherInteger min: yDivisions max: 1) - 1 * yStep)
]

{ #category : 'enumerating-geometry' }
RMD2dSpaceModel >> patchOffsetsAndCentroidsDo: aBlock [

	self patchOffsetsDo: [ :offset |
		aBlock value: offset value: (self centerXFromPatchOffset: offset) value: (self centerYFromPatchOffset: offset) ]
]

{ #category : 'enumerating-memory' }
RMD2dSpaceModel >> patchOffsetsDo: aBlock [

	0 to: self totalMemorySize - 1 by: patchMemorySize do: aBlock
]

{ #category : 'accessing-geometry' }
RMD2dSpaceModel >> patchSize [

	^ patchLength squared
]

{ #category : 'accessing-structure' }
RMD2dSpaceModel >> southOfPatchOffset: anInteger do: aBlock [

	(self yIndexFromPatchOffset: anInteger) > 1 ifTrue: [ aBlock value: anInteger - yStep ]
]

{ #category : 'accessing-memory' }
RMD2dSpaceModel >> totalMemorySize [

	^ xDivisions * yDivisions * patchMemorySize
]

{ #category : 'class access' }
RMD2dSpaceModel >> visualizerClass [

	^ RMD2dVisualizer
]

{ #category : 'accessing-structure' }
RMD2dSpaceModel >> westOfPatchOffset: anInteger do: aBlock [

	(self xIndexFromPatchOffset: anInteger) > 1 ifTrue: [ aBlock value: anInteger - xStep ]
]

{ #category : 'accessing-memory' }
RMD2dSpaceModel >> xIndexFromPatchOffset: anInteger [

	^ anInteger \\ yStep // xStep + 1 min: xDivisions max: 1
]

{ #category : 'accessing-memory' }
RMD2dSpaceModel >> yIndexFromPatchOffset: anInteger [

	^ anInteger // yStep + 1 min: yDivisions max: 1
]
