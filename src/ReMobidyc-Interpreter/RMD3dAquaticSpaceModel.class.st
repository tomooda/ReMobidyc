Class {
	#name : 'RMD3dAquaticSpaceModel',
	#superclass : 'RMDAbstract3dSpaceModel',
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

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
						nextAndDeltaAt: individual + xOffset between: aRMDSimulationModel west and: aRMDSimulationModel east;
						nextAndDeltaAt: individual + yOffset between: aRMDSimulationModel south and: aRMDSimulationModel north;
						nextAndDeltaAt: individual + zOffset between: aRMDSimulationModel ceiling and: aRMDSimulationModel floor ] ]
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
