Class {
	#name : 'RMD3dPatchInitializerPresenter',
	#superclass : 'RMDAgentInitializerPresenter',
	#instVars : [
		'connectivityDropList',
		'xDivisionsField',
		'yDivisionsField',
		'zDivisionsField',
		'sizeField',
		'sizeUnitDropList',
		'verticalLengthField',
		'verticalUnitDropList',
		'domainDropList'
	],
	#category : 'ReMobidyc-Spec2-Editors',
	#package : 'ReMobidyc-Spec2',
	#tag : 'Editors'
}

{ #category : 'accessing' }
RMD3dPatchInitializerPresenter >> agentDefinition [

	^ simulationModel ifNotNil: #patchDefinition
]

{ #category : 'layout' }
RMD3dPatchInitializerPresenter >> defaultLayout [

	<script: 'self new open'>
	<spec>
	^ self newLayout
]

{ #category : 'initialization' }
RMD3dPatchInitializerPresenter >> initializePresenters [

	super initializePresenters.
	connectivityDropList := self newDropList
		                        items: #( 6 );
		                        selectItem: 6;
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
	zDivisionsField := self newNumberInput
		                   beInteger;
		                   bePositive;
		                   whenLastValidNumberChangedDo: [ :int |
				                   | nat |
				                   nat := int max: 1.
				                   zDivisionsField text: nat printString.
				                   node ifNotNil: [ node zDivisions: nat ] ];
		                   yourself.
	domainDropList := self newDropList
		                  items: #( aquatic );
		                  selectItem: #aquatic;
		                  whenSelectedItemChangedDo: [ :domain | domain ifNotNil: [ node ifNotNil: [ node domain: domain ] ] ];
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
							                    newUnit siUnit = (RMDUnit at: 'm') ifFalse: [ numeric := numeric ** 3 ].
							                    node size: (RMDLiteralNode literal: (newUnit fromSI: numeric) printString unit: newUnit).
							                    self updateSizeField ] ];
		                    yourself.




	verticalLengthField := self newNumberInput
		                       beFloat;
		                       bePositive;
		                       whenLastValidNumberChangedDo: [ :val |
			                       node ifNotNil: [ node patchVerticalLength literal: val printString ] ];
		                       yourself.
	verticalUnitDropList := self newDropList
		                        items: {
				                        (RMDUnit at: 'microm').
				                        (RMDUnit at: 'mm').
				                        (RMDUnit at: 'cm').
				                        (RMDUnit at: 'dm').
				                        (RMDUnit at: 'm').
				                        (RMDUnit at: 'km').
				                        (RMDUnit at: 'ft').
				                        (RMDUnit at: 'fm') };
		                        selectIndex: 1;
		                        whenSelectedItemChangedDo: [ :newUnit |
				                        node ifNotNil: [
							                        | numeric |
							                        numeric := node patchVerticalLength numeric.
							                        node patchVerticalLength:
									                        (RMDLiteralNode literal: (newUnit fromSI: numeric) printString unit: newUnit).
							                        self updateVerticalLengthField ] ];
		                        yourself
]

{ #category : 'layout' }
RMD3dPatchInitializerPresenter >> newLayout [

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
				              add: ' x ' asPresenter expand: false;
				              add: zDivisionsField width: 100;
				              add: ' ' asPresenter expand: false;
				              add: domainDropList width: 100;
				              add: ' Patch, each ' asPresenter expand: false;
				              add: sizeField width: 100;
				              add: sizeUnitDropList width: 100;
				              add: ' x ' asPresenter expand: false;
				              add: verticalLengthField width: 100;
				              add: verticalUnitDropList width: 100;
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
RMD3dPatchInitializerPresenter >> nodeChanged [

	super nodeChanged.
	self
		updateConnectivityDropList;
		updateXDivisionsField;
		updateYDivisionsField;
		updateZDivisionsField;
		updateSizeField;
		updateSizeUnitField;
		updateVerticalLengthField;
		updateVerticalLengthUnit;
		updateDomainDropList
]

{ #category : 'accessing' }
RMD3dPatchInitializerPresenter >> preferredHeight [
	^ (node attributeInitializers size + 1) * self class inputTextHeight
]

{ #category : 'accessing' }
RMD3dPatchInitializerPresenter >> sizeField [
	^ sizeField
]

{ #category : 'accessing' }
RMD3dPatchInitializerPresenter >> sizeUnitDropList [
	^ sizeUnitDropList
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateConnectivityDropList [

	node ifNotNil: [ connectivityDropList selectItem: node connectivity ]
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateDomainDropList [

	node ifNotNil: [ domainDropList selectItem: node domain ]
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateSizeField [
	node ifNotNil: [ sizeField text: node size literal ]
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateSizeUnitField [
	node ifNotNil: [ sizeUnitDropList selectItem: node size unit ]
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateVerticalLengthField [

	node ifNotNil: [ verticalLengthField text: node patchVerticalLength literal ]
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateVerticalLengthUnit [

	node ifNotNil: [ verticalUnitDropList selectItem: node patchVerticalLength unit ]
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateXDivisionsField [
	node ifNotNil: [ xDivisionsField text: node xDivisions printString ]
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateYDivisionsField [
	node ifNotNil: [ yDivisionsField text: node yDivisions printString ]
]

{ #category : 'updating' }
RMD3dPatchInitializerPresenter >> updateZDivisionsField [
	node ifNotNil: [ zDivisionsField text: node zDivisions printString ]
]
