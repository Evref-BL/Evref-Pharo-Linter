Class {
	#name : 'ReMethodUseOnlySuperclassMethodCritic',
	#superclass : 'ReAbstractCritique',
	#category : 'Evref-Rules',
	#package : 'Evref-Rules'
}

{ #category : 'accessing' }
ReMethodUseOnlySuperclassMethodCritic >> change [

	^ (RBPullUpMethodRefactoring
		   pullUp: { self sourceAnchor sourceEntity selector }
		   from: self sourceAnchor sourceEntity methodClass)
		  generateChanges;
		  changes
]

{ #category : 'testing' }
ReMethodUseOnlySuperclassMethodCritic >> providesChange [

	^ true
]
