Class {
	#name : 'RMD3dTopViewVisualizer',
	#superclass : 'RMDVisualizer',
	#instVars : [
		'sightDistance'
	],
	#category : 'ReMobidyc-Visualization',
	#package : 'ReMobidyc-Visualization'
}

{ #category : 'private' }
RMD3dTopViewVisualizer >> divisionsFromInterpreter: aRMDInterpreter [

	^ RMD3dPoint x: interpreter spaceModel xDivisions y: interpreter spaceModel yDivisions z: interpreter spaceModel zDivisions
]

{ #category : 'drawing' }
RMD3dTopViewVisualizer >> drawPatch: anInteger color: aColor [

	| position |
	position := self positionOfPatch: anInteger.
	self
		transform: position
		extent: patchExtent xyRectangle
		do: [ :point :extent :canvas | canvas fillRectangle: (Rectangle center: point extent: extent) color: aColor ]
]

{ #category : 'drawing' }
RMD3dTopViewVisualizer >> drawPatchGridWidth: aNumber color: aColor [
]

{ #category : 'drawing' }
RMD3dTopViewVisualizer >> drawWorldColor: aColor [

	baseCanvas fillColor: aColor
]

{ #category : 'initialization' }
RMD3dTopViewVisualizer >> interpreter: aRMDInterpreter [

	super interpreter: aRMDInterpreter.
	sightDistance := worldExtent z
]

{ #category : 'private' }
RMD3dTopViewVisualizer >> patchExtentFromInterpreter: aRMDInterpreter [

	| length depth |
	length := aRMDInterpreter patchLength.
	depth := aRMDInterpreter patchVerticalLength.
	^ RMD3dPoint x: length y: length z: depth
]

{ #category : 'enumerating' }
RMD3dTopViewVisualizer >> patchesDo: aBlock [

	divisions z to: 1 by: -1 do: [ :zIndex |
			1 to: divisions x do: [ :xIndex |
					1 to: divisions y do: [ :yIndex |
							| patch |
							patch := (interpreter spaceModel patchOffsetFromXIndex: xIndex yIndex: yIndex zIndex: zIndex) + interpreter memory patch.
							aBlock value: patch ] ] ]
]

{ #category : 'private' }
RMD3dTopViewVisualizer >> positionOfIndividual: anInteger definition: aRMDAnimatDefinitionNode [

	| x y z |
	x := interpreter readAttribute: 'x' individual: anInteger definition: aRMDAnimatDefinitionNode.
	y := interpreter readAttribute: 'y' individual: anInteger definition: aRMDAnimatDefinitionNode.
	z := interpreter readAttribute: 'z' individual: anInteger definition: aRMDAnimatDefinitionNode.
	^ RMD3dPoint x: x y: y z: z
]

{ #category : 'private' }
RMD3dTopViewVisualizer >> positionOfPatch: anInteger [

	| patchOffset x y z |
	patchOffset := anInteger - interpreter memory patch.
	x := interpreter spaceModel centerXFromPatchOffset: patchOffset.
	y := interpreter spaceModel centerYFromPatchOffset: patchOffset.
	z := interpreter spaceModel centerZFromPatchOffset: patchOffset.
	^ RMD3dPoint x: x y: y z: z
]

{ #category : 'drawing' }
RMD3dTopViewVisualizer >> transform: aRMD3dPoint do: aBlock [

	| perspective x y alpha |
	perspective := sightDistance / (sightDistance + aRMD3dPoint z).
	x := aRMD3dPoint x - (worldExtent x * 0.5) * perspective + (worldExtent x * 0.5).
	y := aRMD3dPoint y - (worldExtent y * 0.5) * perspective + (worldExtent y * 0.5).
	alpha := 1.0 - (aRMD3dPoint z / worldExtent z).
	^ aBlock value: x * scale + offset x @ (y * scale negated + offset y) value: (baseCanvas asAlphaBlendingCanvas: alpha)
]

{ #category : 'drawing' }
RMD3dTopViewVisualizer >> transform: aRMD3dPoint extent: aRectangle do: aBlock [

	| perspective x y alpha |
	perspective := sightDistance / (sightDistance + aRMD3dPoint z).
	x := aRMD3dPoint x - (worldExtent x * 0.5) * perspective + (worldExtent x * 0.5).
	y := aRMD3dPoint y - (worldExtent y * 0.5) * perspective + (worldExtent y * 0.5).
	alpha := 1.0 - (aRMD3dPoint z / worldExtent z).
	^ aBlock value: x * scale + offset x @ (y * scale negated + offset y) value: aRectangle * perspective value: 0.5
]

{ #category : 'private' }
RMD3dTopViewVisualizer >> worldExtentFromInterpreter: aRMDInterpreter [

	^ aRMDInterpreter geometryOfWorld extent
]
