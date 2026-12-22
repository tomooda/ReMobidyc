Class {
	#name : 'RMD2dAttributeInitializerNode',
	#superclass : 'RMDSpatialAttributeInitializerNode',
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'accessing' }
RMD2dAttributeInitializerNode >> addressIn: aRMDInterpreter x: anInteger y: anotherInteger [

	^ aRMDInterpreter patch + (aRMDInterpreter spaceModel patchOffsetFromXIndex: anInteger yIndex: anotherInteger)
]

{ #category : 'reading' }
RMD2dAttributeInitializerNode >> readCSVFile: aFileReference [

	^ aFileReference readStreamDo: [ :stream | (NeoCSVReader on: stream) upToEnd ]
]
