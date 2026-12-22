Class {
	#name : 'RMD3dAttributeInitializerNode',
	#superclass : 'RMDSpatialAttributeInitializerNode',
	#category : 'ReMobidyc-Language-AST',
	#package : 'ReMobidyc-Language',
	#tag : 'AST'
}

{ #category : 'accessing' }
RMD3dAttributeInitializerNode >> addressIn: aRMDInterpreter x: anInteger y: anotherInteger z: yetAnotherInteger [

	^ aRMDInterpreter patch
	  + (aRMDInterpreter spaceModel patchOffsetFromXIndex: anInteger yIndex: anotherInteger zIndex: yetAnotherInteger)
]

{ #category : 'reading' }
RMD3dAttributeInitializerNode >> readCSVFile: aFileReference [

	^ Array streamContents: [ :arraysStream |
			  aFileReference readStreamDo: [ :readStream |
					  [ readStream atEnd ] whileFalse: [
							  (Array streamContents: [ :writeStream |
									   | line |
									   [
										   line := readStream nextLine.
										   line notNil and: [ line notEmpty ] ] whileTrue: [
										   writeStream nextPut: ((line substrings: ',') collect: [ :numString | numString trim asNumber ]) ] ]) ifNotEmpty: [
								  :array | arraysStream nextPut: array ] ] ] ]
]
