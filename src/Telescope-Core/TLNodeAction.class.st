"
A TLNodeAction is the abstract superclass for every action that can only be performed on a node (TLAbstractNode).

"
Class {
	#name : 'TLNodeAction',
	#superclass : 'TLDrawableAction',
	#category : 'Telescope-Core-Actions',
	#package : 'Telescope-Core',
	#tag : 'Actions'
}

{ #category : 'testing' }
TLNodeAction class >> isAbstract [
	^ self = TLNodeAction
]
