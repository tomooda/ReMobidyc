Extension { #name : 'RMDAnimatInitializerNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMDAnimatInitializerNode >> evalIn: aRMDInterpreter [

	| animatDefinition |
	animatDefinition := aRMDInterpreter simulationModel
		                    animatDefinitionAt: animat
		                    ifAbsent: [ ^ (RMDUndefinedAnimatError on: self) signal ].
	self population timesRepeat: [
			| individual |
			individual := aRMDInterpreter memory allocateAnimat: animatDefinition.
			aRMDInterpreter withInitializerContextWithSubject: individual definition: animatDefinition do: [
					aRMDInterpreter spaceModel randomPlaceIndividual: individual definition: animatDefinition interpreter: aRMDInterpreter.
					animatDefinition evalIn: aRMDInterpreter.
					super evalIn: aRMDInterpreter ] ]
]

{ #category : '*ReMobidyc-Interpreter' }
RMDAnimatInitializerNode >> typecheckIn: aRMDInterpreter [

	aRMDInterpreter context
		subjectDefinition: (aRMDInterpreter simulationModel
				 animatDefinitionAt: self animat
				 ifAbsent: [ RMDUndefinedAnimatError signal: self animat ]);
		loadUtilityDefinitions: utilityDefinitions.
	^ super typecheckIn: aRMDInterpreter
]
