Class {
	#name : 'RMDWorldInitializerPresenter',
	#superclass : 'RMDAgentInitializerPresenter',
	#category : 'ReMobidyc-Spec2-Editors',
	#package : 'ReMobidyc-Spec2',
	#tag : 'Editors'
}

{ #category : 'accessing' }
RMDWorldInitializerPresenter >> agentDefinition [

	^ simulationModel ifNotNil: #worldDefinition
]

{ #category : 'layouting' }
RMDWorldInitializerPresenter >> defaultLayout [

	<spec>
	^ super defaultLayout
		  add: 'World with' expand: false;
		  yourself
]

{ #category : 'layouting' }
RMDWorldInitializerPresenter >> newLayout [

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
				              add: ' World with' expand: false;
				              yourself)
		             expand: false;
		             yourself.

	self attributesAndUtilitiesToNewLayout: newLayout.
	newLayout
		add: ((Form extent: 1 @ 4 depth: 32)
				 fillFromYColorBlock: [ :x | Color transparent ];
				 yourself) asPresenter
		height: 5.
	^ newLayout
]

{ #category : 'accessing' }
RMDWorldInitializerPresenter >> preferredHeight [
	^ (node attributeInitializers size + 1) * self class inputTextHeight
]
