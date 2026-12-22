Class {
	#name : 'RMDSpatialAttributeInitializerNode',
	#superclass : 'RMDSyntaxNode',
	#instVars : [
		'identifier',
		'filename'
	],
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'instance creation' }
RMDSpatialAttributeInitializerNode class >> identifier: aString expression: aRMDExpressionNode [
	^ self new
		identifier: aString;
		expression: aRMDExpressionNode;
		yourself
]

{ #category : 'testing' }
RMDSpatialAttributeInitializerNode class >> isAbstract [

	^ self == RMDSpatialAttributeInitializerNode
]

{ #category : 'comparing' }
RMDSpatialAttributeInitializerNode >> = anObject [
	^ self class = anObject class
		and: [ identifier = anObject identifier
				and: [ filename = anObject filename ] ]
]

{ #category : 'enumerating' }
RMDSpatialAttributeInitializerNode >> childrenDo: aBlock [

	
]

{ #category : 'enumerating' }
RMDSpatialAttributeInitializerNode >> childrenTransform: aBlock [

	
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> filename [

	^ filename
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> filename: aString [

	filename := aString
]

{ #category : 'comparing' }
RMDSpatialAttributeInitializerNode >> hash [

	^ identifier hash bitXor: filename hash
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> identifier [
	^ identifier
]

{ #category : 'accessing' }
RMDSpatialAttributeInitializerNode >> identifier: aString [
	identifier := aString
]

{ #category : 'testing' }
RMDSpatialAttributeInitializerNode >> isCorrectSyntax [

	^ (RMDGrammar current attributeInitializer end parse:
		   self printString) = self
]

{ #category : 'printing' }
RMDSpatialAttributeInitializerNode >> isSpatialAttributeInitializerNode [
	^ true
]

{ #category : 'copying' }
RMDSpatialAttributeInitializerNode >> postCopy [

	
]

{ #category : 'printing' }
RMDSpatialAttributeInitializerNode >> printOn: aStream [

	aStream nextPutAll: identifier.
	filename ifNotNil: [
			aStream
				nextPutAll: ' << "';
				nextPutAll: filename;
				nextPutAll: '"' ]
]

{ #category : 'printing' }
RMDSpatialAttributeInitializerNode >> printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection [

	| start |
	start := aStream position + 1.
	aStream nextPutAll: identifier.
	filename ifNotNil: [
			aStream
				nextPutAll: ' << "';
				nextPutAll: filename;
				nextPutAll: '"' ].
	(aCollectionOfRMDSyntaxNode includes: self) ifTrue: [ aCollection add: (start to: aStream position) ]
]

{ #category : 'printing' }
RMDSpatialAttributeInitializerNode >> printShortOn: aStream [

	aStream
		nextPutAll: 'Attribute initializer of ';
		nextPutAll: self identifier
]

{ #category : 'rewriting' }
RMDSpatialAttributeInitializerNode >> replaceChildren: aDictionary [

	aDictionary at: identifier ifPresent: [ :node | identifier := node copy ]
]
