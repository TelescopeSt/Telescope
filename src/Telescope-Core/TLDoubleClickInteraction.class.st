"
A TLDoubleClickInteraction is an interaction that is done on a double click.

"
Class {
	#name : 'TLDoubleClickInteraction',
	#superclass : 'TLInteraction',
	#category : 'Telescope-Core-Interactions',
	#package : 'Telescope-Core',
	#tag : 'Interactions'
}

{ #category : 'generate' }
TLDoubleClickInteraction >> generateWith: aTLConnector on: aTLDrawable targeting: aTargetDrawable [
	aTLConnector generateDoubleClickInteraction: self onDrawable: aTLDrawable targetingDrawable: aTargetDrawable
]

{ #category : 'accessing' }
TLDoubleClickInteraction >> kind [
	^ #doubleclick
]
