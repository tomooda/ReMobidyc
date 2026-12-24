Extension { #name : 'RMD3dPatchInitializerNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMD3dPatchInitializerNode >> evalIn: aRMDInterpreter [

	| patchDefinition |
	patchDefinition := aRMDInterpreter simulationModel patchDefinition.
	aRMDInterpreter memory allocatePatches: xDivisions * yDivisions * zDivisions definition: patchDefinition.
	aRMDInterpreter patchesDo: [ :patch |
			aRMDInterpreter withInitializerContextWithSubject: patch definition: patchDefinition do: [
					patchDefinition evalIn: aRMDInterpreter.
					super evalIn: aRMDInterpreter ] ]
]

{ #category : '*ReMobidyc-Interpreter' }
RMD3dPatchInitializerNode >> typecheckIn: aRMDInterpreter [

	aRMDInterpreter context
		subjectDefinition: aRMDInterpreter simulationModel patchDefinition;
		loadUtilityDefinitions: utilityDefinitions.
	^ super typecheckIn: aRMDInterpreter
]
