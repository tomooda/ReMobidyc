Class {
	#name : 'RMD3dAquaticSpaceModel',
	#superclass : 'RMDAbstract3dSpaceModel',
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

{ #category : 'instance creation' }
RMD3dAquaticSpaceModel class >> cuboidPatches: xDivisions by: yDivisions by: zDivisions length: patchLength unit: aRMDUnit depth: patchVerticalLength unit: patchVerticalLengthUnit [

	^ self new
		  patchLength: patchLength;
		  patchLengthUnit: aRMDUnit;
		  patchVerticalLength: patchVerticalLength;
		  patchVerticalLengthUnit: patchVerticalLengthUnit;
		  xDivisions: xDivisions;
		  yDivisions: yDivisions;
		  zDivisions: zDivisions;
		  yourself
]

{ #category : 'testing' }
RMD3dAquaticSpaceModel class >> isAbstract [

	^ self == RMD3dAquaticSpaceModel or: [ super isAbstract ]
]

{ #category : 'accessing-geometry' }
RMD3dAquaticSpaceModel >> ceiling [

	^ 0.0
]

{ #category : 'operations-geometry' }
RMD3dAquaticSpaceModel >> confineAnimats: aRMDSimulationModel memory: aRMDMemory [

	| north south east west floor ceiling |
	north := self north.
	south := self south.
	east := self east.
	west := self west.
	floor := self floor.
	ceiling := self ceiling.
	aRMDSimulationModel animatDefinitionsDo: [ :animatDef |
			| xOffset yOffset zOffset |
			xOffset := animatDef
				           attributeOffsetAt: 'x'
				           ifAbsent: [ ^ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'x' agent: nil) ].
			yOffset := animatDef
				           attributeOffsetAt: 'y'
				           ifAbsent: [ ^ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'y' agent: nil) ].
			zOffset := animatDef
				           attributeOffsetAt: 'z'
				           ifAbsent: [ ^ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: 'z' agent: nil) ].
			aRMDMemory animatsOf: animatDef identifier do: [ :individual |
					aRMDMemory
						nextAndDeltaAt: individual + xOffset between: west and: east;
						nextAndDeltaAt: individual + yOffset between: south and: north;
						nextAndDeltaAt: individual + zOffset between: ceiling and: floor ] ]
]

{ #category : 'accessing-structure' }
RMD3dAquaticSpaceModel >> downOfPatchOffset: anInteger do: aBlock [

	(self zIndexFromPatchOffset: anInteger) < zDivisions ifTrue: [ aBlock value: anInteger + zStep ]
]

{ #category : 'accessing-geometry' }
RMD3dAquaticSpaceModel >> floor [

	^ patchVerticalLength * zDivisions
]

{ #category : 'accessing-structure' }
RMD3dAquaticSpaceModel >> upOfPatchOffset: anInteger do: aBlock [

	(self zIndexFromPatchOffset: anInteger) > 1 ifTrue: [ aBlock value: anInteger - zStep ]
]
