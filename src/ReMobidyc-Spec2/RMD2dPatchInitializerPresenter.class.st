Class {
	#name : 'RMD2dPatchInitializerPresenter',
	#superclass : 'RMDAgentInitializerPresenter',
	#instVars : [
		'connectivityDropList',
		'xDivisionsField',
		'yDivisionsField',
		'sizeField',
		'sizeUnitDropList'
	],
	#category : 'ReMobidyc-Spec2-Editors',
	#package : 'ReMobidyc-Spec2',
	#tag : 'Editors'
}

{ #category : 'accessing' }
RMD2dPatchInitializerPresenter >> agentDefinition [

	^ simulationModel ifNotNil: #patchDefinition
]

{ #category : 'layout' }
RMD2dPatchInitializerPresenter >> defaultLayout [

	<script: 'self new open'>
	<spec>
	^ self newLayout
]

{ #category : 'initialization' }
RMD2dPatchInitializerPresenter >> initializePresenters [

	super initializePresenters.
	connectivityDropList := self newDropList
		                        items: #( 4 8 );
		                        selectItem: 4;
		                        whenSelectedItemChangedDo: [ :connectivity |
			                        connectivity ifNotNil: [ node ifNotNil: [ node connectivity: connectivity ] ] ];
		                        yourself.
	xDivisionsField := self newNumberInput
		                   beInteger;
		                   bePositive;
		                   whenLastValidNumberChangedDo: [ :int |
				                   | nat |
				                   nat := int max: 1.
				                   xDivisionsField text: nat printString.
				                   node ifNotNil: [ node xDivisions: nat ] ];
		                   yourself.
	yDivisionsField := self newNumberInput
		                   beInteger;
		                   bePositive;
		                   whenLastValidNumberChangedDo: [ :int |
				                   | nat |
				                   nat := int max: 1.
				                   yDivisionsField text: nat printString.
				                   node ifNotNil: [ node yDivisions: nat ] ];
		                   yourself.
	sizeField := self newNumberInput
		             beFloat;
		             bePositive;
		             whenLastValidNumberChangedDo: [ :val | node ifNotNil: [ node size literal: val printString ] ];
		             yourself.
	sizeUnitDropList := self newDropList
		                    items: {
				                    (RMDUnit at: 'microm').
				                    (RMDUnit at: 'mm').
				                    (RMDUnit at: 'cm').
				                    (RMDUnit at: 'dm').
				                    (RMDUnit at: 'm').
				                    (RMDUnit at: 'km').
				                    (RMDUnit at: 'mile').
				                    (RMDUnit at: 'yd').
				                    ((RMDUnit at: 'm') ** 2).
				                    ((RMDUnit at: 'km') ** 2).
				                    (RMDUnit at: 'ac').
				                    (RMDUnit at: 'a').
				                    (RMDUnit at: 'ha') };
		                    selectIndex: 1;
		                    whenSelectedItemChangedDo: [ :newUnit |
				                    node ifNotNil: [
							                    | numeric |
							                    numeric := node length.
							                    newUnit siUnit = (RMDUnit at: 'm') ifFalse: [ numeric := numeric squared ].
							                    node size: (RMDLiteralNode literal: (newUnit fromSI: numeric) printString unit: newUnit).
							                    self updateSizeField ] ];
		                    yourself
]

{ #category : 'layout' }
RMD2dPatchInitializerPresenter >> newLayout [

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
				              add: connectivityDropList width: 50;
				              add: '-way    ' expand: false;
				              add: xDivisionsField width: 100;
				              add: ' x ' asPresenter expand: false;
				              add: yDivisionsField width: 100;
				              add: ' Patch, each ' asPresenter expand: false;
				              add: sizeField width: 100;
				              add: sizeUnitDropList width: 100;
				              add: ' with' asPresenter expand: false;
				              yourself)
		             height: self class inputTextHeight;
		             yourself.
	self attributesAndUtilitiesToNewLayout: newLayout.
	newLayout
		add: ((Form extent: 1 @ 4 depth: 32)
				 fillFromYColorBlock: [ :x | Color transparent ];
				 yourself) asPresenter
		expand: false.
	^ newLayout
]

{ #category : 'accessing' }
RMD2dPatchInitializerPresenter >> nodeChanged [

	super nodeChanged.
	self
		updateConnectivityDropList;
		updateXDivisionsField;
		updateYDivisionsField;
		updateSizeField;
		updateSizeUnitField
]

{ #category : 'accessing' }
RMD2dPatchInitializerPresenter >> preferredHeight [
	^ (node attributeInitializers size + 1) * self class inputTextHeight
]

{ #category : 'accessing' }
RMD2dPatchInitializerPresenter >> sizeField [
	^ sizeField
]

{ #category : 'accessing' }
RMD2dPatchInitializerPresenter >> sizeUnitDropList [
	^ sizeUnitDropList
]

{ #category : 'updating' }
RMD2dPatchInitializerPresenter >> updateConnectivityDropList [

	node ifNotNil: [ connectivityDropList selectItem: node connectivity ]
]

{ #category : 'updating' }
RMD2dPatchInitializerPresenter >> updateSizeField [
	node ifNotNil: [ sizeField text: node size literal ]
]

{ #category : 'updating' }
RMD2dPatchInitializerPresenter >> updateSizeUnitField [
	node ifNotNil: [ sizeUnitDropList selectItem: node size unit ]
]

{ #category : 'updating' }
RMD2dPatchInitializerPresenter >> updateXDivisionsField [
	node ifNotNil: [ xDivisionsField text: node xDivisions printString ]
]

{ #category : 'updating' }
RMD2dPatchInitializerPresenter >> updateYDivisionsField [
	node ifNotNil: [ yDivisionsField text: node yDivisions printString ]
]

{ #category : 'accessing' }
RMD2dPatchInitializerPresenter >> xDivisionsField [
	^ xDivisionsField
]

{ #category : 'accessing' }
RMD2dPatchInitializerPresenter >> yDivisionsField [
	^ yDivisionsField
]
