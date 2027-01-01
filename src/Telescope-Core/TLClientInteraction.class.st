"
I am an interaction handled on the client side, by the web browser that displays the visualization. I am created by a `TLClientAction` and need a connector for the web.

## Variables

### Instance variables

- **eventType** (`TLClientEvent`): the event of the browser that triggers the action. Its class is defined by the Cytoscape connector.
- **fctName** (`String`): the name of the function generated for the script. It is set and used by the extension methods of the Cytoscape connector.

### Class instance variables

- **id** (`Integer`): the last number given by `#nextId`.
"
Class {
	#name : 'TLClientInteraction',
	#superclass : 'TLInteraction',
	#instVars : [
		'eventType',
		'fctName'
	],
	#classInstVars : [
		'id'
	],
	#category : 'Telescope-Core-Interactions',
	#package : 'Telescope-Core',
	#tag : 'Interactions'
}

{ #category : 'accessing' }
TLClientInteraction class >> nextId [

	id ifNil: [ id := 0 ].
	id := id + 1.
	^ id
]

{ #category : 'accessing' }
TLClientInteraction >> eventType [

	<ignoreUnusedVariables: #( fctName )>
	"The variable fctName is only used by the extension methods of Telescope-Cytoscape."
	^ eventType
]

{ #category : 'accessing' }
TLClientInteraction >> eventType: anObject [
	eventType := anObject
]

{ #category : 'generate' }
TLClientInteraction >> generateWith: aTLConnector on: aTLDrawable targeting: aTargetDrawable [
	aTLConnector generateClientInteraction: self onDrawable: aTLDrawable targetingDrawable: aTargetDrawable
]

{ #category : 'testing' }
TLClientInteraction >> isClientSide [
	^ true
]

{ #category : 'accessing' }
TLClientInteraction >> kind [
	^ #client
]
