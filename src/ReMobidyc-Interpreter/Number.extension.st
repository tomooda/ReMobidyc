Extension { #name : 'Number' }

{ #category : '*ReMobidyc-Interpreter' }
Number >> =~= aNumber [

	^ self = aNumber or: [
		  (self - aNumber) abs < (self abs + aNumber abs * 1.0e-10) ]
]

{ #category : '*ReMobidyc-Interpreter' }
Number >> asRMD3dPoint [

	^ RMD3dPoint x: self y: self z: self
]

{ #category : '*ReMobidyc-Interpreter' }
Number >> ifNanOrInfinite: aBlock [

	
]
