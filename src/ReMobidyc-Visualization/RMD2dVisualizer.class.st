Class {
	#name : 'RMD2dVisualizer',
	#superclass : 'RMDVisualizer',
	#category : 'ReMobidyc-Visualization',
	#package : 'ReMobidyc-Visualization'
}

{ #category : 'instance creation' }
RMD2dVisualizer class >> extent: aPoint interpreter: aRMDInterpreter [

	^ self new
		  extent: aPoint;
		  interpreter: aRMDInterpreter;
		  yourself
]

{ #category : 'instance creation' }
RMD2dVisualizer class >> sugarScape [
	^ (self extent: 500 @ 500)
		addBackgroundRendererColor: Color brown;
		addPatchRendererColor: Color green
			alpha: 'here''s grass' asRMDExpression
			between: '0[kcal]' asRMDExpression
			and: '1000000[kcal]' asRMDExpression;
		addAnimatDotRenderer: 'Goat' diameter: 7 color: Color yellow;
		yourself
]

{ #category : 'private' }
RMD2dVisualizer >> patchExtentFromInterpreter: aRMDInterpreter [

	^ aRMDInterpreter patchLength asPoint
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

{ #category : 'private' }
RMD2dVisualizer >> xyDivisionsFromInterpreter: aRMDInterpreter [

	^ interpreter spaceModel xDivisions @ interpreter spaceModel yDivisions
]
