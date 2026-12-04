Class {
	#name : 'RMD3d6waysAquaticSpaceModel',
	#superclass : 'RMD3dAquaticSpaceModel',
	#category : 'ReMobidyc-Interpreter-Space',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Space'
}

{ #category : 'enumerating-structure' }
RMD3d6waysAquaticSpaceModel >> neighborsFromPatchOffset: anInteger patchOffsetsAndVectorsDo: aBlock [

	self eastOfPatchOffset: anInteger do: [ :east |
			aBlock value: east value: {
					patchLength.
					0.0.
					0.0 } ].
	self northOfPatchOffset: anInteger do: [ :north |
			aBlock value: north value: {
					0.0.
					patchLength.
					0.0 } ].
	self westOfPatchOffset: anInteger do: [ :west |
			aBlock value: west value: {
					patchLength negated.
					0.0.
					0.0 } ].
	self southOfPatchOffset: anInteger do: [ :south |
			aBlock value: south value: {
					0.0.
					patchLength negated.
					0.0 } ].
	self upOfPatchOffset: anInteger do: [ :up |
			aBlock value: up value: {
					0.0.
					0.0.
					patchVerticalLength negated } ].
	self downOfPatchOffset: anInteger do: [ :down |
			aBlock value: down value: {
					0.0.
					0.0.
					patchVerticalLength } ]
]

{ #category : 'class access' }
RMD3d6waysAquaticSpaceModel >> visualizerClass [

	^ RMD3dTopViewVisualizer
]
