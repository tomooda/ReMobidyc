Class {
	#name : 'RMDAbstract3dSpaceModel',
	#superclass : 'RMDSpaceModel',
	#instVars : [
		'patchVerticalLength',
		'zDivisions',
		'zStep'
	],
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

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

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> floor [

	^ self subclassResponsibility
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
	zDivisions := 1.
	zStep := 1
]

{ #category : 'accessing-structure' }
RMDAbstract3dSpaceModel >> numberOfPatches [

	^ xDivisions * yDivisions * zDivisions
]

{ #category : 'accessing-geometry' }
RMDAbstract3dSpaceModel >> patchInfoFromPatchOffset: anInteger do: aBlock [

	aBlock value: 'center x' value: (self centerXFromPatchOffset: anInteger).
	aBlock value: 'center y' value: (self centerYFromPatchOffset: anInteger).
	aBlock value: 'center z' value: (self centerZFromPatchOffset: anInteger)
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

{ #category : 'accessing-memory' }
RMDAbstract3dSpaceModel >> zIndexFromPatchOffset: anInteger [

	^ anInteger // zStep + 1 min: zDivisions max: 1
]
