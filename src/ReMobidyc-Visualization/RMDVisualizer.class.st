Class {
	#name : 'RMDVisualizer',
	#superclass : 'Object',
	#instVars : [
		'worldExtent',
		'patchExtent',
		'offset',
		'scale',
		'formExtent',
		'renderers',
		'formToWrite',
		'formToRead',
		'interpreter',
		'baseCanvas',
		'divisions'
	],
	#category : 'ReMobidyc-Visualization',
	#package : 'ReMobidyc-Visualization'
}

{ #category : 'instance creation' }
RMDVisualizer class >> extent: aPoint interpreter: aRMDInterpreter [

	^ self new
		  extent: aPoint;
		  interpreter: aRMDInterpreter;
		  yourself
]

{ #category : 'adding-removing' }
RMDVisualizer >> addAnimatDotRenderer: aString diameter: aNumber color: aColor [

	^ self addRenderer:
		  (RMDAnimatDotRenderer on: aString shapeSize: aNumber color: aColor)
]

{ #category : 'adding-removing' }
RMDVisualizer >> addBackgroundRendererColor: aColor [
	^ self addRendererFirst: (RMDBackgroundColorRenderer color: aColor)
]

{ #category : 'adding-removing' }
RMDVisualizer >> addPatchRenderer: aRMDExpressionNode color: aColor1 value: aRMDLiteralNode1 color: aColor2 value: aRMDLiteralnode2 color: aColor3 [
	^ self
		addRenderer:
			(RMDPatchColorMapRenderer
				expression: aRMDExpressionNode
				color: aColor1
				value: aRMDLiteralNode1
				color: aColor2
				value: aRMDLiteralnode2
				color: aColor3)
]

{ #category : 'adding-removing' }
RMDVisualizer >> addPatchRendererColor: aColor alpha: aRMDExpressionNode between: aNumber and: anotherNumber [
	^ self
		addRenderer:
			(RMDPatchColorAlphaRenderer
				color: aColor
				alpha: aRMDExpressionNode
				between: aNumber
				and: anotherNumber)
]

{ #category : 'adding-removing' }
RMDVisualizer >> addPatchRendererColor: aColor brightness: aRMDExpressionNode between: aNumber and: anotherNumber [
	^ self
		addRenderer:
			(RMDPatchColorBrightnessRenderer
				color: aColor
				brightness: aRMDExpressionNode
				between: aNumber
				and: anotherNumber)
]

{ #category : 'adding-removing' }
RMDVisualizer >> addRenderer: aRMDRenderer [

	renderers add: aRMDRenderer.
	^ aRMDRenderer
]

{ #category : 'adding-removing' }
RMDVisualizer >> addRendererFirst: aRMDRenderer [

	renderers addFirst: aRMDRenderer.
	^ aRMDRenderer
]

{ #category : 'private' }
RMDVisualizer >> divisionsFromInterpreter: aRMDInterpreter [

	^ self subclassResponsibility
]

{ #category : 'drawing' }
RMDVisualizer >> drawImage: aForm forIndividual: anInteger definition: aRMDAnimatDefinitionNode [

	self
		transform: (self positionOfIndividual: anInteger definition: aRMDAnimatDefinitionNode)
		do: [ :point :canvas | canvas translucentImage: aForm at: point ]
]

{ #category : 'drawing' }
RMDVisualizer >> drawPatch: anInteger color: aColor [

	| position |
	position := self positionOfPatch: anInteger.
	self
		transform: position
		extent: patchExtent
		do: [ :point :extent :canvas | canvas fillRectangle: (Rectangle center: point extent: extent) color: aColor ]
]

{ #category : 'drawing' }
RMDVisualizer >> drawPatchGridWidth: aNumber color: aColor [

	self transform: 0.0 @ worldExtent y extent: patchExtent do: [ :origin :extent :canvas |
			0 to: divisions x do: [ :x |
					canvas
						line: x * extent x @ 0.0 + origin
						to: x * extent x @ (extent y * divisions y) + origin
						width: aNumber
						color: aColor ].
			0 to: divisions y do: [ :y |
					canvas
						line: 0.0 @ (y * extent y) + origin
						to: extent x * divisions x @ (y * extent y) + origin
						width: aNumber
						color: aColor ] ]
]

{ #category : 'drawing' }
RMDVisualizer >> drawPolygon: aCollectionOfPoint color: aColor forIndividual: anInteger definition: aRMDAnimatDefinitionNode [

	self transform: (self positionOfIndividual: anInteger definition: aRMDAnimatDefinitionNode) do: [ :point :canvas |
			canvas
				drawPolygon: (aCollectionOfPoint collect: [ :p | point + p ])
				color: aColor
				borderWidth: 0
				borderColor: aColor ]
]

{ #category : 'drawing' }
RMDVisualizer >> drawRectangleExtent: aNumberOrPoint color: aColor forIndividual: anInteger definition: aRMDAnimatDefinitionNode [

	self
		transform: (self positionOfIndividual: anInteger definition: aRMDAnimatDefinitionNode)
		do: [ :point :canvas | canvas fillRectangle: (Rectangle center: point extent: aNumberOrPoint asPoint) color: aColor ]
]

{ #category : 'drawing' }
RMDVisualizer >> drawWorldColor: aColor [

	self
		transform: worldExtent * 0.5
		extent: worldExtent
		do: [ :center :extent :canvas | canvas fillRectangle: (Rectangle center: center extent: extent) color: aColor ]
]

{ #category : 'accessing' }
RMDVisualizer >> extent [
	^ formExtent
]

{ #category : 'accessing' }
RMDVisualizer >> extent: aPoint [

	formExtent := aPoint.
	(formToRead isNil or: [ formToRead extent ~= aPoint ]) ifTrue: [ formToRead := Form extent: aPoint depth: 32 ].
	(formToWrite isNil or: [ formToWrite extent ~= aPoint ]) ifTrue: [
			formToWrite := Form extent: aPoint depth: 32.
			baseCanvas := formToWrite getCanvas ]
]

{ #category : 'initialization' }
RMDVisualizer >> initialize [
	super initialize.
	renderers := OrderedCollection new
]

{ #category : 'accessing' }
RMDVisualizer >> interpreter [

	^ interpreter
]

{ #category : 'initialization' }
RMDVisualizer >> interpreter: aRMDInterpreter [

	interpreter := aRMDInterpreter.
	worldExtent := self worldExtentFromInterpreter: aRMDInterpreter.
	patchExtent := self patchExtentFromInterpreter: aRMDInterpreter.
	divisions := self divisionsFromInterpreter: aRMDInterpreter.
	scale := formExtent x asFloat / worldExtent x min: formExtent y asFloat / worldExtent y.
	offset := formExtent x - (worldExtent x * scale) / 2.0 @ (formExtent y - (formExtent y - (worldExtent y * scale) / 2.0)).
	renderers do: [ :renderer | renderer initializeWith: aRMDInterpreter ]
]

{ #category : 'private' }
RMDVisualizer >> patchExtentFromInterpreter: aRMDInterpreter [

	^ self subclassResponsibility
]

{ #category : 'enumerating' }
RMDVisualizer >> patchesDo: aBlock [

	^ self subclassResponsibility
]

{ #category : 'private' }
RMDVisualizer >> positionOfIndividual: anInteger definition: aRMDAnimatDefinitionNode [

	^ self subclassResponsibility
]

{ #category : 'private' }
RMDVisualizer >> positionOfPatch: anInteger [

	^ self subclassResponsibility
]

{ #category : 'adding-removing' }
RMDVisualizer >> removeRenderer: aRMDRenderer ifAbsent: errorBlock [
	renderers remove: aRMDRenderer ifAbsent: [ ^ errorBlock value ].
	^ aRMDRenderer
]

{ #category : 'enumerating' }
RMDVisualizer >> renderersDo: aBlock [
	renderers do: aBlock
]

{ #category : 'enumerating' }
RMDVisualizer >> renderersReverseDo: aBlock [
	renderers reverseDo: aBlock
]

{ #category : 'private' }
RMDVisualizer >> swapForms [

	| form |
	form := formToRead.
	formToRead := formToWrite.
	formToWrite := form.
	baseCanvas := formToWrite getCanvas
]

{ #category : 'drawing' }
RMDVisualizer >> transform: aPoint do: aBlock [

	^ self subclassResponsibility
]

{ #category : 'drawing' }
RMDVisualizer >> transform: aPoint extent: anotherPoint do: aBlock [

	^ self subclassResponsibility
]

{ #category : 'visualizing' }
RMDVisualizer >> visualize: aRMDInterpreter [

	baseCanvas fillColor: Color white.
	renderers do: [ :renderer | renderer renderOn: self ].
	self swapForms.
	^ formToRead
]

{ #category : 'private' }
RMDVisualizer >> worldExtentFromInterpreter: aRMDInterpreter [

	^ self subclassResponsibility
]
