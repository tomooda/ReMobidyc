Extension { #name : 'Point' }

{ #category : '*ReMobidyc-Interpreter' }
Point >> @ aNumber [

	^ RMD3dPoint x: x y: y z: aNumber
]

{ #category : '*ReMobidyc-Interpreter' }
Point >> asRMD3dPoint [

	^ RMD3dPoint x: x y: y z: 0.0
]
