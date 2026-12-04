Extension { #name : 'RMDDensityOfIndividualsInPatchDirectiveNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMDDensityOfIndividualsInPatchDirectiveNode >> evalIn: aRMDInterpreter [

	| size |
	size := aRMDInterpreter patchSize.
	^ size = 0.0
		  ifTrue: [ 0.0 ]
		  ifFalse: [ (aRMDInterpreter numberOfIndividualsInPatch: animatName) / size ]
]

{ #category : '*ReMobidyc-Interpreter' }
RMDDensityOfIndividualsInPatchDirectiveNode >> typecheckIn: aRMDInterpreter [

	aRMDInterpreter simulationModel
		stagesOf: animatName
		do: [ :animatDef | ^ type := RMDType noDimension / aRMDInterpreter spaceModel dimension ].
	^ RMDUndefinedAnimatError on: animatName
]
