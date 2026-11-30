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
