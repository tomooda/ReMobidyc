Class {
	#name : 'RMD2dAttributeInitializerNode',
	#superclass : 'RMDSpatialAttributeInitializerNode',
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'instance creation' }
RMD2dAttributeInitializerNode class >> identifier: aString xDivisions: anInteger yDivisions: anotherInteger values: anArrayOfFloat unit: aRMDUnit [

	^ self new
		  identifier: aString;
		  xDivisions: anInteger;
		  yDivisions: anotherInteger;
		  values: anArrayOfFloat;
		  unit: aRMDUnit;
		  yourself
]

{ #category : 'printing' }
RMD2dAttributeInitializerNode >> printOn: aStream [

	aStream
		nextPutAll: identifier;
		nextPutAll: ' << ['.
	xDivisions printOn: aStream.
	aStream nextPutAll: ','.
	yDivisions printOn: aStream.
	aStream nextPutAll: '] '.
	values do: [ :value | value printOn: aStream ] separatedBy: [ aStream nextPutAll: ', ' ].
	aStream nextPutAll: ' ['.
	unit printOn: aStream.
	aStream nextPutAll: ']'
]

{ #category : 'printing' }
RMD2dAttributeInitializerNode >> printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection [

	| start |
	start := aStream position + 1.
	aStream
		nextPutAll: identifier;
		nextPutAll: ' << ['.
	xDivisions printOn: aStream.
	aStream nextPutAll: ','.
	yDivisions printOn: aStream.
	aStream nextPutAll: '] '.
	values do: [ :value | value printOn: aStream ] separatedBy: [ aStream nextPutAll: ', ' ].
	aStream nextPutAll: ' ['.
	unit printOn: aStream.
	aStream nextPutAll: ']'.
	(aCollectionOfRMDSyntaxNode includes: self) ifTrue: [ aCollection add: (start to: aStream position) ]
]

{ #category : 'accessing' }
RMD2dAttributeInitializerNode >> valueIn: aRMDInterpreter [

	| patch patchOffset spaceModel xIndex yIndex |
	patch := aRMDInterpreter context subject.
	patchOffset := patch - aRMDInterpreter memory patch.
	spaceModel := aRMDInterpreter spaceModel.
	xIndex := spaceModel xIndexFromPatchOffset: patchOffset.
	yIndex := spaceModel yIndexFromPatchOffset: patchOffset.
	^ values at: yIndex - 1 * xDivisions + xIndex
]
