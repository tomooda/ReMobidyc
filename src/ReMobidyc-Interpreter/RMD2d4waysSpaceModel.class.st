Class {
	#name : 'RMD2d4waysSpaceModel',
	#superclass : 'RMDAbstract2dSpaceModel',
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

{ #category : 'enumerating-structure' }
RMD2d4waysSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsAndVectorsDo: aBlock [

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
RMD2d4waysSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsDo: aBlock [

	self eastOfPatchOffset: anInteger do: aBlock.
	self northOfPatchOffset: anInteger do: aBlock.
	self westOfPatchOffset: anInteger do: aBlock.
	self southOfPatchOffset: anInteger do: aBlock
]
