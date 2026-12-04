Extension { #name : 'RMDDensityOfIndividualsInWorldDirectiveNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMDDensityOfIndividualsInWorldDirectiveNode >> evalIn: aRMDInterpreter [

	| size |
	size := aRMDInterpreter spaceModel worldSize.
	^ size = 0.0
		  ifTrue: [ 0.0 ]
		  ifFalse: [ (aRMDInterpreter numberOfIndividualsInWorld: animatName) / size ]
]

{ #category : '*ReMobidyc-Interpreter' }
RMDDensityOfIndividualsInWorldDirectiveNode >> typecheckIn: aRMDInterpreter [

	aRMDInterpreter simulationModel
		stagesOf: animatName
		do: [ :animatDef | ^ type := RMDType noDimension / aRMDInterpreter spaceModel dimension ].
	^ RMDUndefinedAnimatError on: animatName
]
