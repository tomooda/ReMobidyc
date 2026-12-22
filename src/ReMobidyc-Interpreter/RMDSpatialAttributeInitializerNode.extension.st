Extension { #name : 'RMDSpatialAttributeInitializerNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMDSpatialAttributeInitializerNode >> addressIn: aRMDInterpreter [

	^ aRMDInterpreter context subject + (self offsetIn: aRMDInterpreter)
]

{ #category : '*ReMobidyc-Interpreter' }
RMDSpatialAttributeInitializerNode >> offsetIn: aRMDInterpreter [

	^ aRMDInterpreter context subjectDefinition
		  offsetAt: identifier
		  ifAbsent: [ ^ RMDUndefinedAttributeError signal: self ]
]

{ #category : '*ReMobidyc-Interpreter' }
RMDSpatialAttributeInitializerNode >> typecheckIn: aRMDInterpreter [

	^ aRMDInterpreter
		  typeOfVariable: identifier
		  agent: nil
		  ifAbsent: [ ^ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: identifier agent: nil) ]
]
