Class {
	#name : 'RMDAbstractAttributeInitializerNode',
	#superclass : 'RMDSyntaxNode',
	#instVars : [
		'identifier'
	],
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'testing' }
RMDAbstractAttributeInitializerNode class >> isAbstract [

	^ self == RMDAbstractAttributeInitializerNode
]

{ #category : 'comparing' }
RMDAbstractAttributeInitializerNode >> = anObject [

	^ self class = anObject class and: [ identifier = anObject identifier ]
]

{ #category : 'comparing' }
RMDAbstractAttributeInitializerNode >> hash [

	^ self class hash bitXor: identifier hash
]

{ #category : 'accessing' }
RMDAbstractAttributeInitializerNode >> identifier [
	^ identifier
]

{ #category : 'accessing' }
RMDAbstractAttributeInitializerNode >> identifier: aString [
	identifier := aString
]

{ #category : 'accessing' }
RMDAbstractAttributeInitializerNode >> patchInitializer: aRMDPatchInitializer [
]

{ #category : 'accessing' }
RMDAbstractAttributeInitializerNode >> valueIn: aRMDInterpreter [

	^ self subclassResponsibility
]
