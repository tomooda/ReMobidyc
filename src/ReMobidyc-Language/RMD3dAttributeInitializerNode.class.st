Class {
	#name : 'RMD3dAttributeInitializerNode',
	#superclass : 'RMDSpatialAttributeInitializerNode',
	#instVars : [
		'zDivisions'
	],
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'instance creation' }
RMD3dAttributeInitializerNode class >> identifier: aString xDivisions: anInteger yDivisions: anotherInteger zDivisions: yetAnotherInteger values: anArrayOfFloat unit: aRMDUnit [

	^ self new
		  identifier: aString;
		  xDivisions: anInteger;
		  yDivisions: anotherInteger;
		  zDivisions: yetAnotherInteger;
		  values: anArrayOfFloat;
		  unit: aRMDUnit;
		  yourself
]

{ #category : 'printing' }
RMD3dAttributeInitializerNode >> printOn: aStream [

	aStream
		nextPutAll: identifier;
		nextPutAll: ' << ['.
	xDivisions printOn: aStream.
	aStream nextPutAll: ','.
	yDivisions printOn: aStream.
	aStream nextPutAll: ','.
	zDivisions printOn: aStream.
	aStream nextPutAll: '] '.
	values do: [ :value | value printOn: aStream ] separatedBy: [ aStream nextPutAll: ', ' ].
	aStream nextPutAll: ' ['.
	unit printOn: aStream.
	aStream nextPutAll: ']'
]

{ #category : 'printing' }
RMD3dAttributeInitializerNode >> printOn: aStream ifIncludedIn: aCollectionOfRMDSyntaxNode addSectionTo: aCollection [

	| start |
	start := aStream position + 1.
	aStream
		nextPutAll: identifier;
		nextPutAll: ' << ['.
	xDivisions printOn: aStream.
	aStream nextPutAll: ','.
	yDivisions printOn: aStream.
	aStream nextPutAll: ','.
	zDivisions printOn: aStream.
	aStream nextPutAll: '] '.
	values do: [ :value | value printOn: aStream ] separatedBy: [ aStream nextPutAll: ', ' ].
	aStream nextPutAll: ' ['.
	unit printOn: aStream.
	aStream nextPutAll: ']'.
	(aCollectionOfRMDSyntaxNode includes: self) ifTrue: [ aCollection add: (start to: aStream position) ]
]

{ #category : 'accessing' }
RMD3dAttributeInitializerNode >> valueIn: aRMDInterpreter [

	| patch patchOffset spaceModel xIndex yIndex zIndex |
	patch := aRMDInterpreter context subject.
	patchOffset := patch - aRMDInterpreter memory patch.
	spaceModel := aRMDInterpreter spaceModel.
	xIndex := spaceModel xIndexFromPatchOffset: patchOffset.
	yIndex := spaceModel yIndexFromPatchOffset: patchOffset.
	zIndex := spaceModel zIndexFromPatchOffset: patchOffset.
	^ values at: zIndex - 1 * xDivisions * yDivisions + (yIndex - 1 * xDivisions) + xIndex
]

{ #category : 'accessing' }
RMD3dAttributeInitializerNode >> zDivisions [

	^ zDivisions
]

{ #category : 'accessing' }
RMD3dAttributeInitializerNode >> zDivisions: anInteger [

	zDivisions := anInteger
]
