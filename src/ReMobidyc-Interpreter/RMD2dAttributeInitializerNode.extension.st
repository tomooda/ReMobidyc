Extension { #name : 'RMD2dAttributeInitializerNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMD2dAttributeInitializerNode >> evalIn: aRMDInterpreter [

	(self readCSVFile: filename asFileReference) withIndexDo: [ :array :y |
		array withIndexDo: [ :value :x | aRMDInterpreter writeNext: value to: (self addressIn: aRMDInterpreter x: x y: y) ] ]
]
