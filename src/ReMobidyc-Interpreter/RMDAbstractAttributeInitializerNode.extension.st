Extension { #name : 'RMDAbstractAttributeInitializerNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMDAbstractAttributeInitializerNode >> addressIn: aRMDInterpreter [

	^ aRMDInterpreter context subject + (self offsetIn: aRMDInterpreter)
]

{ #category : '*ReMobidyc-Interpreter' }
RMDAbstractAttributeInitializerNode >> evalIn: aRMDInterpreter [

	(self valueIn: aRMDInterpreter) ifNotNil: [ :value | aRMDInterpreter writeNext: value to: (self addressIn: aRMDInterpreter) ]
]

{ #category : '*ReMobidyc-Interpreter' }
RMDAbstractAttributeInitializerNode >> offsetIn: aRMDInterpreter [

	^ aRMDInterpreter context subjectDefinition
		  offsetAt: identifier
		  ifAbsent: [ ^ RMDUndefinedAttributeError signal: self ]
]
