Class {
	#name : 'RMD2d8waysSpaceModel',
	#superclass : 'RMDAbstract2dSpaceModel',
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

{ #category : 'enumerating-structure' }
RMD2d8waysSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsAndVectorsDo: aBlock [

	self eastOfPatchOffset: anInteger do: [ :east |
			aBlock value: east value: {
					patchLength.
					0.0 } ].
	self northOfPatchOffset: anInteger do: [ :north |
			aBlock value: north value: {
					0.0.
					patchLength }.
			self eastOfPatchOffset: north do: [ :northEast |
					aBlock value: northEast value: {
							patchLength.
							patchLength } ].
			self westOfPatchOffset: north do: [ :northWest |
					aBlock value: northWest value: {
							patchLength negated.
							patchLength } ] ].
	self westOfPatchOffset: anInteger do: [ :west |
			aBlock value: west value: {
					patchLength negated.
					0.0 } ].
	self southOfPatchOffset: anInteger do: [ :south |
			aBlock value: south value: {
					0.0.
					patchLength negated }.
			self eastOfPatchOffset: south do: [ :southEast |
					aBlock value: southEast value: {
							patchLength.
							patchLength negated } ].
			self westOfPatchOffset: south do: [ :southWest |
					aBlock value: southWest value: {
							patchLength negated.
							patchLength negated } ] ]
]

{ #category : 'enumerating-structure' }
RMD2d8waysSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsDo: aBlock [

	self eastOfPatchOffset: anInteger do: aBlock.
	self northOfPatchOffset: anInteger do: [ :north |
			aBlock value: north.
			self eastOfPatchOffset: north do: aBlock.
			self westOfPatchOffset: north do: aBlock ].
	self westOfPatchOffset: anInteger do: aBlock.
	self southOfPatchOffset: anInteger do: [ :south |
			aBlock value: south.
			self eastOfPatchOffset: south do: aBlock.
			self westOfPatchOffset: south do: aBlock ]
]
