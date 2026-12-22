Extension { #name : 'RMD3dAttributeInitializerNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMD3dAttributeInitializerNode >> evalIn: aRMDInterpreter [

	(self readCSVFile: filename asFileReference) withIndexDo: [ :arrays :z |
			arrays withIndexDo: [ :array :y |
					array withIndexDo: [ :value :x |
							aRMDInterpreter writeNext: value to: (self
									 addressIn: aRMDInterpreter
									 x: x
									 y: y
									 z: z) ] ] ]
]
