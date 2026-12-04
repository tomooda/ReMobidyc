Class {
	#name : 'RMD2dVisualizer',
	#superclass : 'RMDVisualizer',
	#category : 'ReMobidyc-Visualization',
	#package : 'ReMobidyc-Visualization'
}

{ #category : 'private' }
RMD2dVisualizer >> divisionsFromInterpreter: aRMDInterpreter [

	^ interpreter spaceModel xDivisions @ interpreter spaceModel yDivisions
]

{ #category : 'private' }
RMD2dVisualizer >> patchExtentFromInterpreter: aRMDInterpreter [

	^ aRMDInterpreter patchLength asPoint
]

{ #category : 'enumerating' }
RMD2dVisualizer >> patchesDo: aBlock [

	interpreter patchesDo: aBlock
]

{ #category : 'private' }
RMD2dVisualizer >> positionOfIndividual: anInteger definition: aRMDAnimatDefinitionNode [

	| x y |
	x := interpreter readAttribute: 'x' individual: anInteger definition: aRMDAnimatDefinitionNode.
	y := interpreter readAttribute: 'y' individual: anInteger definition: aRMDAnimatDefinitionNode.
	^ x @ y
]

{ #category : 'private' }
RMD2dVisualizer >> positionOfPatch: anInteger [

	| patchOffset x y |
	patchOffset := anInteger - interpreter memory patch.
	x := interpreter spaceModel centerXFromPatchOffset: patchOffset.
	y := interpreter spaceModel centerYFromPatchOffset: patchOffset.
	^ x @ y
]

{ #category : 'drawing' }
RMD2dVisualizer >> transform: aPoint do: aBlock [

	^ aBlock value: aPoint x * scale + offset x @ (aPoint y * scale negated + offset y) value: baseCanvas
]

{ #category : 'drawing' }
RMD2dVisualizer >> transform: aPoint extent: anotherPoint do: aBlock [

	^ aBlock value: aPoint x * scale + offset x @ (aPoint y * scale negated + offset y) value: anotherPoint * scale value: baseCanvas
]

{ #category : 'private' }
RMD2dVisualizer >> worldExtentFromInterpreter: aRMDInterpreter [

	^ aRMDInterpreter geometryOfWorld extent
]
