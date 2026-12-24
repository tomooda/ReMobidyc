Class {
	#name : 'RMDAgentInitializerPresenter',
	#superclass : 'RMDSyntaxNodePresenter',
	#category : 'ReMobidyc-Spec2-Editors',
	#package : 'ReMobidyc-Spec2',
	#tag : 'Editors'
}

{ #category : 'testing' }
RMDAgentInitializerPresenter class >> isAbstract [

	^ self == RMDAgentInitializerPresenter
]

{ #category : 'operations' }
RMDAgentInitializerPresenter >> addAttributeInitializer [

	self newMenu
		addGroup: [ :group |
			self uninitializedAttributes do: [ :identifier |
					group addItem: [ :item |
							item
								name: identifier;
								action: [ self addAttributeInitializer: identifier ] ] ] ];
		openWithSpecAtPointer
]

{ #category : 'operations' }
RMDAgentInitializerPresenter >> addAttributeInitializer: aString [

	node ifNotNil: [
		node attributeInitializers: (node attributeInitializers copyWith:
				 ((self agentDefinition ifNotNil: [ :agentDef |
					   (agentDef attributeDeclarationAt: aString ifAbsent: [ nil ])
						   ifNotNil: #asAttributeInitializerNode ]) ifNil: [
					  RMDAttributeInitializerNode
						  identifier: aString
						  expression: '0' asRMDExpression ])).
		self owner ifNotNil: #nodeChanged ifNil: [ self nodeChanged ] ]
]

{ #category : 'accessing' }
RMDAgentInitializerPresenter >> agentDefinition [

	^ self subclassResponsibility
]

{ #category : 'layouting' }
RMDAgentInitializerPresenter >> attributesAndUtilitiesToNewLayout: newLayout [

	node ifNotNil: [
			node complementUtilityDefinitions.
			node attributeInitializers do: [ :initializer |
					newLayout
						add: (SpBoxLayout newHorizontal
								 add: (self newButton
										  icon: self removeIcon;
										  action: [ self removeAttributeInitializer: initializer identifier ])
								 expand: false;
								 add: (initializer asPresenter
										  whenExpressionSubmitDo: [ :txt | self updateLayout ];
										  disableIdentifier;
										  yourself);
								 yourself)
						expand: false;
						yourself ].
			node utilityDefinitions ifNotEmpty: [ :utils |
					newLayout add: 'where' expand: false.
					utils do: [ :util |
							newLayout
								add: (util asPresenter
										 whenExpressionSubmitDo: [ :txt | self updateLayout ];
										 disableIdentifier;
										 yourself)
								expand: false ] ] ].
	self uninitializedAttributes ifNotEmpty: [
			newLayout add: (SpBoxLayout newHorizontal
					 add: (self newButton
							  icon: self addIcon;
							  action: [ self addAttributeInitializer ];
							  yourself)
					 expand: false;
					 yourself) ].
	^ newLayout
]

{ #category : 'layout' }
RMDAgentInitializerPresenter >> defaultLayout [
	<spec>
	^ SpBoxLayout newVertical
		borderWidth: 0;
		spacing: 0;
		yourself
]

{ #category : 'initialization' }
RMDAgentInitializerPresenter >> initializePresenters [

	super initializePresenters.
	self whenBuiltDo: [ self updateLayout ]
]

{ #category : 'layouting' }
RMDAgentInitializerPresenter >> newLayout [

	^ self subclassResponsibility
]

{ #category : 'updating' }
RMDAgentInitializerPresenter >> nodeChanged [
	self updateLayout
]

{ #category : 'operations' }
RMDAgentInitializerPresenter >> removeAttributeInitializer: aString [

	node ifNotNil: [
		node attributeInitializers:
			(node attributeInitializers reject: [ :initializer |
				 initializer identifier = aString ]).
		self owner ifNotNil: #nodeChanged ifNil: [ self nodeChanged ] ]
]

{ #category : 'accessing' }
RMDAgentInitializerPresenter >> simulationModel: aRMDSimulationModel [

	super simulationModel: aRMDSimulationModel.
	self updateLayout
]

{ #category : 'accessing' }
RMDAgentInitializerPresenter >> uninitializedAttributes [

	^ self agentDefinition ifNil: [ #(  ) ] ifNotNil: [ :agentDef |
		  (agentDef allAttributeDeclarations collect: #identifier)
			  copyWithoutAll: (node attributeInitializers collect: #identifier) ]
]

{ #category : 'updating' }
RMDAgentInitializerPresenter >> updateLayout [

	self layout: self newLayout.
	self withAdapterDo: [ :a |
			a widgetDo: [ :w |
					w
						borderColor: Color lightGray;
						borderWidth: 2;
						color: (Color gray: 0.95) ] ]
]
