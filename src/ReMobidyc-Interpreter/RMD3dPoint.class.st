Class {
	#name : 'RMD3dPoint',
	#superclass : 'Object',
	#instVars : [
		'x',
		'y',
		'z'
	],
	#category : 'ReMobidyc-Interpreter-Utilities',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Utilities'
}

{ #category : 'instance creation' }
RMD3dPoint class >> x: aNumber y: anotherNumber z: yetAnotherNumber [

	^ self new
		  setX: aNumber y: anotherNumber z: yetAnotherNumber;
		  yourself
]

{ #category : 'arithmetic' }
RMD3dPoint >> * aRMD3dPoint [

	^ aRMD3dPoint isRMD3dPoint
		  ifTrue: [ self class x: x * aRMD3dPoint x y: y * aRMD3dPoint y z: z * aRMD3dPoint z ]
		  ifFalse: [
				  | p |
				  p := aRMD3dPoint asRMD3dPoint.
				  self class x: x * p x y: y * p y z: z * p z ]
]

{ #category : 'arithmetic' }
RMD3dPoint >> + aRMD3dPoint [

	^ aRMD3dPoint isRMD3dPoint
		  ifTrue: [ self class x: x + aRMD3dPoint x y: y + aRMD3dPoint y z: z + aRMD3dPoint z ]
		  ifFalse: [
				  | p |
				  p := aRMD3dPoint asRMD3dPoint.
				  self class x: x + p x y: y + p y z: z + p z ]
]

{ #category : 'arithmetic' }
RMD3dPoint >> - aRMD3dPoint [

	^ aRMD3dPoint isRMD3dPoint
		  ifTrue: [ self class x: x - aRMD3dPoint x y: y - aRMD3dPoint y z: z - aRMD3dPoint z ]
		  ifFalse: [
				  | p |
				  p := aRMD3dPoint asRMD3dPoint.
				  self class x: x - p x y: y - p y z: z - p z ]
]

{ #category : 'arithmetic' }
RMD3dPoint >> / aRMD3dPoint [

	^ aRMD3dPoint isRMD3dPoint
		  ifTrue: [ self class x: x / aRMD3dPoint x y: y / aRMD3dPoint y z: z / aRMD3dPoint z ]
		  ifFalse: [
				  | p |
				  p := aRMD3dPoint asRMD3dPoint.
				  self class x: x / p x y: y / p y z: z / p z ]
]

{ #category : 'arithmetic' }
RMD3dPoint >> // aRMD3dPoint [

	^ aRMD3dPoint isRMD3dPoint
		  ifTrue: [ self class x: x // aRMD3dPoint x y: y // aRMD3dPoint y z: z // aRMD3dPoint z ]
		  ifFalse: [
				  | p |
				  p := aRMD3dPoint asRMD3dPoint.
				  self class x: x // p x y: y // p y z: z // p z ]
]

{ #category : 'testing' }
RMD3dPoint >> isRMD3dPoint [

	^ true
]

{ #category : 'initialization' }
RMD3dPoint >> setX: aNumber y: anotherNumber z: yetAnotherNumber [

	x := aNumber.
	y := anotherNumber.
	z := yetAnotherNumber
]

{ #category : 'accessing' }
RMD3dPoint >> x [

	^ x
]

{ #category : 'accessing' }
RMD3dPoint >> y [

	^ y
]

{ #category : 'accessing' }
RMD3dPoint >> z [

	^ z
]
