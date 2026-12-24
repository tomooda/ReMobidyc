Class {
	#name : 'RMDPatchInitializerNode',
	#superclass : 'RMDAgentInitializerNode',
	#instVars : [
		'xDivisions',
		'yDivisions',
		'connectivity',
		'size',
		'length'
	],
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'comparing' }
RMDPatchInitializerNode >> = anObject [
	^ self class = anObject class
		and: [ xDivisions = anObject xDivisions
				and:
					[ yDivisions = anObject yDivisions and: [ size = anObject size ] ] ]
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> agentName [

	^ 'Patch'
]

{ #category : 'enumerating' }
RMDPatchInitializerNode >> childrenDo: aBlock [

	size ifNotNil: [ aBlock value: size ].
	super childrenDo: aBlock
]

{ #category : 'enumerating' }
RMDPatchInitializerNode >> childrenTransform: aBlock [

	size ifNotNil: [ size := aBlock value: size ].
	super childrenTransform: aBlock
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> connectivity [

	^ connectivity
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> connectivity: anInteger [

	connectivity := anInteger
]

{ #category : 'defaults' }
RMDPatchInitializerNode >> defaultConnectivity [

	^ self subclassResponsibility
]

{ #category : 'comparing' }
RMDPatchInitializerNode >> hash [
	^ (((super hash bitXor: xDivisions hash) bitXor: yDivisions hash)
		bitXor: size hash) bitXor: length hash
]

{ #category : 'initialization' }
RMDPatchInitializerNode >> initialize [

	super initialize.
	connectivity := self defaultConnectivity
]

{ #category : 'testing' }
RMDPatchInitializerNode >> isCorrectSyntax [

	^ (RMDGrammar current patchInitializer end parse: self printString)
	  = self
]

{ #category : 'testing' }
RMDPatchInitializerNode >> isPatchInitializerNode [
	^ true
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> length [
	^ length
		ifNil: [ length := size unit siUnit = RMDUnit m
				ifTrue: [ size numeric ]
				ifFalse: [ size unit siUnit = RMDUnit m2
						ifTrue: [ size numeric sqrt ]
						ifFalse: [ nil ] ] ]
]

{ #category : 'copying' }
RMDPatchInitializerNode >> postCopy [
	super postCopy.
	size := size copy
]

{ #category : 'printing' }
RMDPatchInitializerNode >> printOn: aStream [

	^ self subclassResponsibility
]

{ #category : 'printing' }
RMDPatchInitializerNode >> printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection [

	^ self subclassResponsibility
]

{ #category : 'rewriting' }
RMDPatchInitializerNode >> replaceChildren: aDictionary [
	super replaceChildren: aDictionary.
	aDictionary at: size ifPresent: [ :node | size := node copy ].
	length := nil
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> size [
	^ size
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> size: aRMDLiteralNode [
	size := aRMDLiteralNode.
	length := nil
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> spaceModel [

	^ self subclassResponsibility
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> xDivisions [
	^ xDivisions
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> xDivisions: anInteger [
	xDivisions := anInteger
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> yDivisions [
	^ yDivisions
]

{ #category : 'accessing' }
RMDPatchInitializerNode >> yDivisions: anInteger [
	yDivisions := anInteger
]
