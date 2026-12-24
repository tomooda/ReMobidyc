Class {
	#name : 'RMDAnimatInitializerPresenter',
	#superclass : 'RMDAgentInitializerPresenter',
	#instVars : [
		'populationField',
		'animatField',
		'removeButton',
		'removeButtonAction'
	],
	#category : 'ReMobidyc-Spec2-Editors',
	#package : 'ReMobidyc-Spec2',
	#tag : 'Editors'
}

{ #category : 'accessing' }
RMDAnimatInitializerPresenter >> agentDefinition [

	^ simulationModel ifNotNil: [
		  simulationModel animatDefinitionAt: node animat ifAbsent: [ nil ] ]
]

{ #category : 'api' }
RMDAnimatInitializerPresenter >> animatEnabled: aBoolean [
	animatField enabled: aBoolean = true
]

{ #category : 'accessing' }
RMDAnimatInitializerPresenter >> animatField [
	^ animatField
]

{ #category : 'layout' }
RMDAnimatInitializerPresenter >> defaultLayout [

	<script: 'self new open'>
	<spec>
	^ super defaultLayout
		  add: (SpBoxLayout newHorizontal
				   vAlignCenter;
				   add: populationField width: 100;
				   add: ' ' expand: false;
				   add: animatField width: 200;
				   add: ' with' expand: false)
		  expand: false;
		  yourself
]

{ #category : 'api' }
RMDAnimatInitializerPresenter >> disableAnimat [
	animatField disable
]

{ #category : 'api' }
RMDAnimatInitializerPresenter >> enableAnimat [
	animatField enable
]

{ #category : 'initialization' }
RMDAnimatInitializerPresenter >> initializePresenters [

	super initializePresenters.
	populationField := self newNumberInput
		                   beInteger;
		                   whenLastValidNumberChangedDo: [ :int |
				                   | nat |
				                   nat := int max: 1.
				                   node ifNotNil: [ node population: nat ].
				                   populationField text: nat printString ];
		                   yourself.
	animatField := self newAnimatInput
		               whenLastValidTextChangedDo: [ :text | node animat: text asString ];
		               yourself.
	removeButton := self newButton
		                label: '';
		                icon: self removeIcon;
		                action: [ removeButtonAction cull: node ];
		                yourself.
	removeButtonAction := [ :n |  ]
]

{ #category : 'layouting' }
RMDAnimatInitializerPresenter >> newLayout [

	| newLayout |
	newLayout := SpBoxLayout newVertical
		             borderWidth: 1;
		             spacing: 5;
		             add: ((Form extent: 1 @ 4 depth: 32)
				              fillFromYColorBlock: [ :x | Color transparent ];
				              yourself) asPresenter
		             expand: false;
		             add: (SpBoxLayout newHorizontal
				              vAlignCenter;
				              add: populationField width: 100;
				              add: ' ' asPresenter expand: false;
				              add: animatField width: 200;
				              add: ' with' asPresenter expand: false;
				              yourself)
		             expand: false;
		             yourself.
	self attributesAndUtilitiesToNewLayout: newLayout.
	newLayout add: removeButton expand: false.
	^ newLayout
]

{ #category : 'accessing' }
RMDAnimatInitializerPresenter >> nodeChanged [
	super nodeChanged.
	self
		updatePopulationField;
		updateAnimatField
]

{ #category : 'accessing' }
RMDAnimatInitializerPresenter >> populationField [
	^ populationField
]

{ #category : 'accessing' }
RMDAnimatInitializerPresenter >> preferredHeight [

	^ node attributeInitializers size + 1 * self class inputTextHeight
	  + self class buttonHeight
]

{ #category : 'api' }
RMDAnimatInitializerPresenter >> removeButtonAction [
	^ removeButtonAction
]

{ #category : 'api' }
RMDAnimatInitializerPresenter >> removeButtonAction: aBlock [

	removeButtonAction := aBlock
]

{ #category : 'updating' }
RMDAnimatInitializerPresenter >> updateAnimatField [
	node ifNotNil: [ animatField text: node animat ]
]

{ #category : 'updating' }
RMDAnimatInitializerPresenter >> updatePopulationField [
	node ifNotNil: [ populationField text: node population printString ]
]

{ #category : 'api-events' }
RMDAnimatInitializerPresenter >> whenAnimatEnabledChangedDo: aBlock [
	animatField whenEnabledChangedDo: aBlock
]
