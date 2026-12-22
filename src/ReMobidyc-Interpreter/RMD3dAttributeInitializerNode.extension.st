Extension { #name : 'RMD3dAttributeInitializerNode' }

{ #category : '*ReMobidyc-Interpreter' }
RMD3dAttributeInitializerNode >> typecheckIn: aRMDInterpreter [

	| type spaceModel |
	type := aRMDInterpreter
		        typeOfVariable: identifier
		        agent: nil
		        ifAbsent: [ ^ RMDUndefinedAttributeError signal: (RMDAttributeVariableNode identifier: identifier agent: nil) ].
	spaceModel := aRMDInterpreter spaceModel.
	spaceModel is3dSpace ifFalse: [ RMDSpaceMismatchError signal: self ].
	xDivisions = spaceModel xDivisions ifFalse: [ RMDSpaceMismatchError signal: self ].
	yDivisions = spaceModel yDivisions ifFalse: [ RMDSpaceMismatchError signal: self ].
	zDivisions = spaceModel zDivisions ifFalse: [ RMDSpaceMismatchError signal: self ].
	xDivisions * yDivisions * zDivisions = values size ifFalse: [ RMDSpaceMismatchError signal: self ].
	^ [ (RMDType unit: unit) unify: type ]
		  on: RMDTypeUnificationError
		  do: [ :ex |
				  ex resignalAs: (RMDTypeError
						   on: self
						   subnode: aRMDInterpreter simulationModel patchInitializer
						   type: ex type1
						   subnode: self
						   type: ex type2) ]
]
