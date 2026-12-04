Class {
	#name : 'RMD3dBox',
	#superclass : 'Object',
	#instVars : [
		'minX',
		'minY',
		'minZ',
		'maxX',
		'maxY',
		'maxZ'
	],
	#category : 'ReMobidyc-Interpreter-Utilities',
	#package : 'ReMobidyc-Interpreter',
	#tag : 'Utilities'
}

{ #category : 'accessing' }
RMD3dBox class >> centerX: x y: y z: z extentX: ex y: ey z: ez [

	^ self
		  minX: x - ex abs
		  minY: y - ey abs
		  minZ: z - ez abs
		  maxX: x + ex abs
		  maxY: y + ex abs
		  maxZ: z + ez abs
]

{ #category : 'accessing' }
RMD3dBox class >> minX: minX minY: minY minZ: minZ maxX: maxX maxY: maxY maxZ: maxZ [

	^ self new
		  minX: minX;
		  minY: minY;
		  minZ: minZ;
		  maxX: maxX;
		  maxY: maxY;
		  maxZ: maxZ;
		  yourself
]

{ #category : 'accessing' }
RMD3dBox class >> x: x1 y: y1 z: z1 andX: x2 y: y2 z: z2 [

	^ self
		  minX: (x1 min: x2)
		  minY: (y1 min: y2)
		  minZ: (z1 min: z2)
		  maxX: (x1 max: x2)
		  maxY: (y1 max: y2)
		  maxZ: (z1 max: z2)
]

{ #category : 'arithmetic' }
RMD3dBox >> * aNumber [

	^ self class
		  minX: minX * aNumber
		  minY: minY * aNumber
		  minZ: minZ * aNumber
		  maxX: maxX * aNumber
		  maxY: maxY * aNumber
		  maxZ: maxZ * aNumber
]

{ #category : 'accessing' }
RMD3dBox >> center [

	^ RMD3dPoint x: maxX + minX / 2.0 y: maxY + minY / 2.0 z: maxZ + minZ / 2.0
]

{ #category : 'accessing' }
RMD3dBox >> corner [

	^ RMD3dPoint x: maxX y: maxY z: maxZ
]

{ #category : 'accessing' }
RMD3dBox >> extent [

	^ RMD3dPoint x: maxX - minX y: maxY - minY z: maxZ - minZ
]

{ #category : 'accessing' }
RMD3dBox >> maxX [

	^ maxX
]

{ #category : 'accessing' }
RMD3dBox >> maxX: aNumber [

	maxX := aNumber
]

{ #category : 'accessing' }
RMD3dBox >> maxY [

	^ maxY
]

{ #category : 'accessing' }
RMD3dBox >> maxY: aNumber [

	maxY := aNumber
]

{ #category : 'accessing' }
RMD3dBox >> maxZ [

	^ maxZ
]

{ #category : 'accessing' }
RMD3dBox >> maxZ: aNumber [

	maxZ := aNumber
]

{ #category : 'accessing' }
RMD3dBox >> minX [

	^ minX
]

{ #category : 'accessing' }
RMD3dBox >> minX: aNumber [

	minX := aNumber
]

{ #category : 'accessing' }
RMD3dBox >> minY [

	^ minY
]

{ #category : 'accessing' }
RMD3dBox >> minY: aNumber [

	minY := aNumber
]

{ #category : 'accessing' }
RMD3dBox >> minZ [

	^ minZ
]

{ #category : 'accessing' }
RMD3dBox >> minZ: aNumber [

	minZ := aNumber
]

{ #category : 'accessing' }
RMD3dBox >> origin [

	^ RMD3dPoint x: minX y: minY z: minZ
]

{ #category : 'accessing' }
RMD3dBox >> xyRectangle [

	^ Rectangle origin: minX @ minY corner: maxX @ maxY
]
