Class {
	#name : 'RMD2dSpatialDataPresenter',
	#superclass : 'RMDPresenter',
	#instVars : [
		'xDivisionsField',
		'yDivisionsField',
		'valueFields',
		'unitField'
	],
	#category : 'ReMobidyc-Spec2-Editors',
	#package : 'ReMobidyc-Spec2',
	#tag : 'Editors'
}

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> applyTo: aRMD2dSpatialAttributeInitializerNode [

	aRMD2dSpatialAttributeInitializerNode
		xDivisions: self xDivisions;
		yDivisions: self yDivisions;
		values: self values;
		unit: self unit
]

{ #category : 'layout' }
RMD2dSpatialDataPresenter >> defaultLayout [

	<script: 'self new open'>
	| newLayout |
	newLayout := SpBoxLayout newVertical
		             spacing: 4;
		             add: (SpBoxLayout newHorizontal
				              vAlignEnd;
				              add: 'divisions ' expand: false;
				              add: xDivisionsField width: 100;
				              add: ' x  ' expand: false;
				              add: yDivisionsField width: 100;
				              yourself)
		             expand: false;
		             add: (SpBoxLayout newHorizontal
				              vAlignEnd;
				              add: 'unit ' expand: false;
				              add: unitField width: 100)
		             expand: false;
		             yourself.
	1 to: self yDivisions do: [ :y |
			| row |
			row := SpBoxLayout newHorizontal spacing: 4.
			1 to: self xDivisions do: [ :x | row add: ((valueFields at: y) at: x) expand: true ].
			newLayout add: row expand: false ].
	^ newLayout
]

{ #category : 'updating' }
RMD2dSpatialDataPresenter >> dimensionsChanged [

	self updateValueFields
]

{ #category : 'initialization' }
RMD2dSpatialDataPresenter >> initializePresenters [

	super initializePresenters.
	xDivisionsField := self newNumberInput
		                   beInteger;
		                   bePositive;
		                   number: 1;
		                   whenLastValidNumberChangedDo: [ self dimensionsChanged ];
		                   yourself.
	yDivisionsField := self newNumberInput
		                   beInteger;
		                   bePositive;
		                   number: 1;
		                   whenLastValidNumberChangedDo: [ self dimensionsChanged ];
		                   yourself.
	valueFields := OrderedCollection with: (OrderedCollection with: self newValueField).
	unitField := self newSyntaxNodeTextInput
		             parser: RMDGrammar current unit end;
		             allowEmpty;
		             contextMenu: [
				             | menu |
				             menu := self newMenu.
				             menu addItem: [ :item |
							             item
								             name: 'Template...';
								             subMenu: unitField templateMenu ] ];
		             whenSyntaxNodeChangedDo: [ :unit | unit ifNotNil: [ self unitChanged ] ];
		             yourself
]

{ #category : 'instance creation' }
RMD2dSpatialDataPresenter >> newValueField [
	"^ (self instantiate: SpNumberInputFieldPresenter)
		  beFloat;
		  number: 0.0;
		  yourself"

	^ self newSyntaxNodeTextInput
		  parser: RMDGrammar current float end;
		  syntaxNode: 0.0;
		  yourself
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> unit [

	^ unitField syntaxNode
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> unit: aRMDUnit [

	unitField syntaxNode: aRMDUnit
]

{ #category : 'updating' }
RMD2dSpatialDataPresenter >> unitChanged [
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> updateFrom: aRMD2dSpatialAttributeInitializerNode [

	self
		xDivisions: aRMD2dSpatialAttributeInitializerNode xDivisions;
		yDivisions: aRMD2dSpatialAttributeInitializerNode yDivisions;
		values: aRMD2dSpatialAttributeInitializerNode values;
		unit: aRMD2dSpatialAttributeInitializerNode unit
]

{ #category : 'updating' }
RMD2dSpatialDataPresenter >> updateValueFields [

	| xDivisions yDivisions |
	(xDivisions := self xDivisions) isInteger ifFalse: [ ^ nil ].
	(yDivisions := self yDivisions) isInteger ifFalse: [ ^ nil ].
	xDivisions > 0 ifFalse: [ ^ nil ].
	yDivisions > 0 ifFalse: [ ^ nil ].
	valueFields size < yDivisions ifTrue: [ yDivisions - valueFields size timesRepeat: [ valueFields add: OrderedCollection new ] ].
	1 to: yDivisions do: [ :y |
			| fields |
			fields := valueFields at: y.
			fields size < xDivisions ifTrue: [ xDivisions - fields size timesRepeat: [ fields add: self newValueField ] ] ].
	self layout: self defaultLayout
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> values [

	^ Array streamContents: [ :stream |
			  1 to: self yDivisions do: [ :yIndex |
			  1 to: self xDivisions do: [ :xIndex | stream nextPut: ((valueFields at: yIndex) at: xIndex) syntaxNode ] ] ]
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> values: anArrayOfNumber [

	anArrayOfNumber readStreamDo: [ :stream |
			1 to: self yDivisions do: [ :yIndex |
			1 to: self xDivisions do: [ :xIndex | ((valueFields at: yIndex) at: xIndex) syntaxNode: stream next ] ] ]
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> xDivisions [

	^ xDivisionsField number
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> xDivisions: anInteger [

	(anInteger isInteger and: [ anInteger > 0 ]) ifTrue: [
			xDivisionsField number: anInteger.
			self dimensionsChanged ]
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> yDivisions [

	^ yDivisionsField number
]

{ #category : 'accessing' }
RMD2dSpatialDataPresenter >> yDivisions: anInteger [

	(anInteger isInteger and: [ anInteger > 0 ]) ifTrue: [
			yDivisionsField number: anInteger.
			self dimensionsChanged ]
]
