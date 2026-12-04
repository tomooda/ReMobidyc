Class {
	#name : 'RMDAbstract3dSpaceModel',
	#superclass : 'RMDSpaceModel',
	#instVars : [
		'patchVerticalLength',
		'patchVerticalLengthUnit',
		'zDivisions',
		'zStep'
	],
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

{ #category : 'testing' }
RMDAbstract3dSpaceModel class >> isAbstract [

	^ self == RMDAbstract3dSpaceModel
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> ceiling [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> centerZFromPatchOffset: anInteger [

	^ (self zIndexFromPatchOffset: anInteger) asFloat - 0.5 * patchVerticalLength
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> dimension [

	^ RMDType volume
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> downOfPatchOffset: anInteger do: aBlock [

	^ self subclassResponsibility
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> floor [

	^ self subclassResponsibility
]

{ #category : 'enumerating-geometry' }
RMDAbstract3dSpaceModel >> fromIndividual: anInteger definition: aRMDAnimatDefinitionNode memory: aRMDMemory withinRadius: aNumber patchOffsetsDo: aBlock [

	| x y z d2 |
	x := aRMDMemory at: anInteger + (aRMDAnimatDefinitionNode offsetAt: 'x' ifAbsent: [ ]).
	y := aRMDMemory at: anInteger + (aRMDAnimatDefinitionNode offsetAt: 'y' ifAbsent: [ ]).
	z := aRMDMemory at: anInteger + (aRMDAnimatDefinitionNode offsetAt: 'z' ifAbsent: [ ]).
	d2 := aNumber squared.
	((self xIndexFromX: x - aNumber) max: 1) to: ((self xIndexFromX: x + aNumber) min: xDivisions) do: [ :xIndex |
			| x1 x2 dx dy |
			x1 := xIndex * patchLength.
			x2 := x1 - patchLength.
			dx := (x1 - x) abs min: (x2 - x) abs.
			dy := (d2 - dx squared) sqrt.
			((self yIndexFromY: y - dy) max: 1) to: ((self yIndexFromY: y + dy) min: yDivisions) do: [ :yIndex |
					| y1 y2 ddy ddz |
					y1 := yIndex * patchLength.
					y2 := y1 - patchLength.
					ddy := (y1 - y) abs min: (y2 - y) abs.
					ddz := (d2 - ddy squared) sqrt.
					((self zIndexFromZ: z - ddz) max: 1) to: ((self zIndexFromZ: z + ddz) min: zDivisions) do: [ :zIndex |
					aBlock value: (self patchOffsetFromXIndex: xIndex yIndex: yIndex zIndex: zIndex) ] ] ]
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> geometryFromPatchOffset: anInteger [

	^ RMD3dBox
		  centerX: (self centerXFromPatchOffset: anInteger)
		  y: (self centerYFromPatchOffset: anInteger)
		  z: (self centerZFromPatchOffset: anInteger)
		  extentX: patchLength
		  y: patchLength
		  z: patchVerticalLength
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> geometryOfWorld [

	^ RMD3dBox
		  x: self west
		  y: self south
		  z: self floor
		  andX: self east
		  y: self north
		  z: self ceiling
]

{ #category : 'initialization' }
RMDAbstract3dSpaceModel >> initialize [

	super initialize.
	patchVerticalLength := 1.0.
	patchVerticalLengthUnit := RMDUnit m.
	zDivisions := 1.
	zStep := 1
]

{ #category : 'testing' }
RMDAbstract3dSpaceModel >> is3dSpace [

	^ true
]

{ #category : 'enumerating-structure' }
RMDAbstract3dSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsDo: aBlock [

	self eastOfPatchOffset: anInteger do: aBlock.
	self northOfPatchOffset: anInteger do: aBlock.
	self westOfPatchOffset: anInteger do: aBlock.
	self southOfPatchOffset: anInteger do: aBlock.
	self upOfPatchOffset: anInteger do: aBlock.
	self downOfPatchOffset: anInteger do: aBlock
]

{ #category : 'accessing-structure' }
RMDAbstract3dSpaceModel >> numberOfPatches [

	^ xDivisions * yDivisions * zDivisions
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> patchInfoFromPatchOffset: anInteger do: aBlock [

	aBlock value: 'center x' value: patchLengthUnit value: (self centerXFromPatchOffset: anInteger).
	aBlock value: 'center y' value: patchLengthUnit value: (self centerYFromPatchOffset: anInteger).
	aBlock value: 'center z' value: patchVerticalLengthUnit value: (self centerZFromPatchOffset: anInteger)
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> patchInfoKeysDo: aBlock [

	aBlock
		value: 'center x' value: patchLengthUnit;
		value: 'center y' value: patchLengthUnit;
		value: 'center z' value: patchVerticalLengthUnit
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> patchOffsetAtIndividual: anInteger definition: aRMDAgentDefinitionNode memory: aRMDMemory [

	| x y z |
	x := aRMDMemory at: anInteger + (aRMDAgentDefinitionNode
			      offsetAt: 'x'
			      ifAbsent: [ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'x' agent: nil) ]).
	y := aRMDMemory at: anInteger + (aRMDAgentDefinitionNode
			      offsetAt: 'y'
			      ifAbsent: [ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'y' agent: nil) ]).
	z := aRMDMemory at: anInteger + (aRMDAgentDefinitionNode
			      offsetAt: 'z'
			      ifAbsent: [ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'z' agent: nil) ]).
	^ self patchOffsetFromX: x y: y z: z
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> patchOffsetFromX: aNumber y: anotherNumber z: yetAnotherNumber [

	^ (aNumber // patchLength min: xDivisions - 1 max: 0) * xStep
	  + ((anotherNumber // patchLength min: yDivisions - 1 max: 0) * yStep)
	  + ((anotherNumber // patchVerticalLength min: zDivisions - 1 max: 0) * zStep)
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> patchOffsetFromXIndex: anInteger yIndex: anotherInteger zIndex: yetAnotherInteger [

	^ (anInteger min: xDivisions max: 1) - 1 * xStep + ((anotherInteger min: yDivisions max: 1) - 1 * yStep)
	  + ((yetAnotherInteger min: zDivisions max: 1) - 1 * zStep)
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> patchSize [

	^ patchLength squared * patchVerticalLength
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> patchVerticalLength [

	^ patchVerticalLength
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> patchVerticalLength: aNumber [

	patchVerticalLength := aNumber
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> patchVerticalLengthUnit [

	^ patchVerticalLengthUnit
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> patchVerticalLengthUnit: aRMDUnit [

	patchVerticalLengthUnit := aRMDUnit
]

{ #category : 'operations-animat' }
RMDAbstract3dSpaceModel >> randomPlaceIndividual: anInteger definition: aRMDAnimatDefinition interpreter: aRMDInterpreter [

	aRMDInterpreter
		writeNext: aRMDInterpreter random * patchLength * xDivisions
		to: anInteger + (aRMDAnimatDefinition offsetAt: 'x' ifAbsent: [ ^ RMDUndefinedAttributeError signal: self ]);
		writeNext: aRMDInterpreter random * patchLength * yDivisions
		to: anInteger + (aRMDAnimatDefinition offsetAt: 'y' ifAbsent: [ ^ RMDUndefinedAttributeError signal: self ]);
		writeNext: aRMDInterpreter random * patchVerticalLength * zDivisions
		to: anInteger + (aRMDAnimatDefinition offsetAt: 'z' ifAbsent: [ ^ RMDUndefinedAttributeError signal: self ])
]

{ #category : 'accessing-modeling' }
RMDAbstract3dSpaceModel >> spatialAttributeDeclarations [

	^ {
		  (RMDAttributeDeclarationNode identifier: 'x' unit: patchLengthUnit).
		  (RMDAttributeDeclarationNode identifier: 'y' unit: patchLengthUnit).
		  (RMDAttributeDeclarationNode identifier: 'z' unit: patchVerticalLengthUnit) }
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> totalMemorySize [

	^ xDivisions * yDivisions * zDivisions * patchMemorySize
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> upOfPatchOffset: anInteger do: aBlock [

	^ self subclassResponsibility
]

{ #category : 'updating' }
RMDAbstract3dSpaceModel >> updateMemorySteps [

	super updateMemorySteps.
	zStep := yStep * yDivisions
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> xIndexFromPatchOffset: anInteger [

	^ anInteger \\ yStep // xStep + 1 min: xDivisions max: 1
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> yIndexFromPatchOffset: anInteger [

	^ anInteger \\ zStep // yStep + 1 min: yDivisions max: 1
]

{ #category : 'accessing-structure' }
RMDAbstract3dSpaceModel >> zDivisions [

	^ zDivisions
]

{ #category : 'accessing-structure' }
RMDAbstract3dSpaceModel >> zDivisions: anInteger [

	zDivisions := anInteger
]

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> zIndexFromPatchOffset: anInteger [

	^ anInteger // zStep + 1 min: zDivisions max: 1
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> zIndexFromZ: aNumber [

	^ aNumber // patchVerticalLength + 1
]
