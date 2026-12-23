Class {
	#name : 'RMDSpatialAttributeInitializerPresenter',
	#superclass : 'RMDSyntaxNodePresenter',
	#instVars : [
		'identifierField',
		'tableButton',
		'spatialDataPresenter'
	],
	#category : 'ReMobidyc-Spec2-Editors',
	#package : 'ReMobidyc-Spec2',
	#tag : 'Editors'
}

{ #category : 'layout' }
RMDSpatialAttributeInitializerPresenter >> defaultLayout [

	<script: 'self new open'>
	<spec>
	^ SpBoxLayout newVertical
		  add: (SpBoxLayout newHorizontal
				   vAlignCenter;
				   add: '     ' expand: false;
				   add: identifierField width: 100;
				   add: ' >> ' expand: false;
				   add: tableButton ;
				   yourself)
		  expand: false
]

{ #category : 'api' }
RMDSpatialAttributeInitializerPresenter >> disableIdentifier [

	identifierField disable
]

{ #category : 'api' }
RMDSpatialAttributeInitializerPresenter >> enableIdentifier [

	identifierField enable
]

{ #category : 'initialization' }
RMDSpatialAttributeInitializerPresenter >> initializePresenters [

	super initializePresenters.
	identifierField := self newSyntaxNodeTextInput
		                   beIdentifier;
		                   whenLastValidSyntaxNodeChangedDo: [
			                   node ifNotNil: [ identifierField text asString trim ifNotEmpty: [ :id | node identifier: id ] ] ];
		                   yourself.
	tableButton := self newButton
		               label: 'data';
		               action: [ self openSpatialData ];
		               yourself
]

{ #category : 'instance creation' }
RMDSpatialAttributeInitializerPresenter >> newSpatialData [

	^ self instantiate: RMD2dSpatialDataPresenter
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerPresenter >> nodeChanged [

	self updateIdentifierField
]

{ #category : 'operations' }
RMDSpatialAttributeInitializerPresenter >> openSpatialData [

	| dataTable |
	dataTable := self newSpatialData.
	dataTable updateFrom: node.
	dataTable openModal ifTrue: [ dataTable applyTo: node ]
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerPresenter >> preferredHeight [

	^ self class inputTextHeight max: self class buttonHeight
]

{ #category : 'updating' }
RMDSpatialAttributeInitializerPresenter >> updateIdentifierField [

	identifierField text: node identifier
]
