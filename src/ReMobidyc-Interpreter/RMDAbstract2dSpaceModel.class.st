Class {
	#name : 'RMDAbstract2dSpaceModel',
	#superclass : 'RMDSpaceModel',
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

{ #category : 'testing' }
RMDAbstract2dSpaceModel class >> isAbstract [

	^ self == RMDAbstract2dSpaceModel
]

{ #category : 'instance creation' }
RMDAbstract2dSpaceModel class >> squarePatches: xDivisions by: yDivisions length: patchLength unit: aRMDUnit [

	^ self new
		  patchLength: patchLength;
		  patchLengthUnit: aRMDUnit;
		  xDivisions: xDivisions;
		  yDivisions: yDivisions;
		  yourself
]

{ #category : 'operations-geometry' }
RMDAbstract2dSpaceModel >> confineAnimats: aRMDSimulationModel memory: aRMDMemory [

	| north south east west |
	north := self north.
	south := self south.
	east := self east.
	west := self west.
	aRMDSimulationModel animatDefinitionsDo: [ :animatDef |
			| xOffset yOffset |
			xOffset := animatDef
				           attributeOffsetAt: 'x'
				           ifAbsent: [ ^ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'x' agent: nil) ].
			yOffset := animatDef
				           attributeOffsetAt: 'y'
				           ifAbsent: [ ^ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'y' agent: nil) ].
			aRMDMemory animatsOf: animatDef identifier do: [ :individual |
					aRMDMemory
						nextAndDeltaAt: individual + xOffset between: west and: east;
						nextAndDeltaAt: individual + yOffset between: south and: north ] ]
]

{ #category : 'accessing-geometry' }
RMDAbstract2dSpaceModel >> dimension [

	^ RMDType area
]

{ #category : 'enumerating-geometry' }
RMDAbstract2dSpaceModel >> fromIndividual: anInteger definition: aRMDAnimatDefinitionNode memory: aRMDMemory withinRadius: aNumber patchOffsetsDo: aBlock [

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
RMDAbstract2dSpaceModel >> geometryFromPatchOffset: anInteger [

	^ Rectangle center: (self centerXFromPatchOffset: anInteger) @ (self centerYFromPatchOffset: anInteger) extent: patchLength @ patchLength
]

{ #category : 'accessing-geometry' }
RMDAbstract2dSpaceModel >> geometryOfWorld [

	^ Rectangle origin: self west @ self south corner: self east @ self north
]

{ #category : 'testing' }
RMDAbstract2dSpaceModel >> is2dSpace [

	^ true
]

{ #category : 'accessing-structure' }
RMDAbstract2dSpaceModel >> numberOfPatches [

	^ xDivisions * yDivisions
]

{ #category : 'accessing-geometry' }
RMDAbstract2dSpaceModel >> patchInfoFromPatchOffset: anInteger do: aBlock [

	aBlock value: 'center x' value: patchLengthUnit value: (self centerXFromPatchOffset: anInteger).
	aBlock value: 'center y' value: patchLengthUnit value: (self centerYFromPatchOffset: anInteger)
]

{ #category : 'accessing-geometry' }
RMDAbstract2dSpaceModel >> patchInfoKeysDo: aBlock [

	aBlock
		value: 'center x' value: patchLengthUnit;
		value: 'center y' value: patchLengthUnit
]

{ #category : 'accessing-memory' }
RMDAbstract2dSpaceModel >> patchOffsetAtIndividual: anInteger definition: aRMDAgentDefinitionNode memory: aRMDMemory [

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
RMDAbstract2dSpaceModel >> patchOffsetFromX: aNumber y: anotherNumber [

	^ (aNumber // patchLength min: xDivisions - 1 max: 0) * xStep
	  + ((anotherNumber // patchLength min: yDivisions - 1 max: 0) * yStep)
]

{ #category : 'accessing-memory' }
RMDAbstract2dSpaceModel >> patchOffsetFromXIndex: anInteger yIndex: anotherInteger [

	^ (anInteger min: xDivisions max: 1) - 1 * xStep + ((anotherInteger min: yDivisions max: 1) - 1 * yStep)
]

{ #category : 'enumerating-geometry' }
RMDAbstract2dSpaceModel >> patchOffsetsAndCentroidsDo: aBlock [

	self patchOffsetsDo: [ :offset |
		aBlock value: offset value: (self centerXFromPatchOffset: offset) value: (self centerYFromPatchOffset: offset) ]
]

{ #category : 'accessing-geometry' }
RMDAbstract2dSpaceModel >> patchSize [

	^ patchLength squared
]

{ #category : 'operations-animat' }
RMDAbstract2dSpaceModel >> randomPlaceIndividual: anInteger definition: aRMDAnimatDefinition interpreter: aRMDInterpreter [

	aRMDInterpreter
		writeNext: aRMDInterpreter random * patchLength * xDivisions
		to: anInteger + (aRMDAnimatDefinition offsetAt: 'x' ifAbsent: [ ^ RMDUndefinedAttributeError signal: self ]);
		writeNext: aRMDInterpreter random * patchLength * yDivisions
		to: anInteger + (aRMDAnimatDefinition offsetAt: 'y' ifAbsent: [ ^ RMDUndefinedAttributeError signal: self ])
]

{ #category : 'accessing-memory' }
RMDAbstract2dSpaceModel >> totalMemorySize [

	^ xDivisions * yDivisions * patchMemorySize
]

{ #category : 'class access' }
RMDAbstract2dSpaceModel >> visualizerClass [

	^ RMD2dVisualizer
]

{ #category : 'accessing-memory' }
RMDAbstract2dSpaceModel >> xIndexFromPatchOffset: anInteger [

	^ anInteger \\ yStep // xStep + 1 min: xDivisions max: 1
]

{ #category : 'accessing-memory' }
RMDAbstract2dSpaceModel >> yIndexFromPatchOffset: anInteger [

	^ anInteger // yStep + 1 min: yDivisions max: 1
]
