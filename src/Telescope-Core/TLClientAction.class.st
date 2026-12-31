"
I am an action executed on the client side, by the web browser that displays the visualization, without a call to the image. My interactions are created with the messages `#onMouseClick`, `#onMouseOver` and the similar ones.

I only work with the Cytoscape connector: it is the one that defines `TLClientEvent`, the events that I use.

## Variables

### Instance variables

- **scriptDSL** (`Object`): the script that the client executes.
"
Class {
	#name : 'TLClientAction',
	#superclass : 'TLDrawableAction',
	#instVars : [
		'scriptDSL'
	],
	#category : 'Telescope-Core-Actions',
	#package : 'Telescope-Core',
	#tag : 'Actions'
}

{ #category : 'instance creation' }
TLClientAction class >> scriptDSL: anObject [
	^ self new
		scriptDSL: anObject;
		yourself
]

{ #category : 'action' }
TLClientAction >> actionOn: aTLDrawable [

	"The client executes the action, not the image"

	self shouldNotImplement
]

{ #category : 'sugar' }
TLClientAction >> onMouseClick [
	^ TLClickInteraction new
		action: self;
		eventType: TLClientEvent mouseClick;
		yourself
]

{ #category : 'sugar' }
TLClientAction >> onMouseDbClick [
	^ TLClickInteraction new
		action: self;
		eventType: TLClientEvent mouseDbClick;
		yourself
]

{ #category : 'sugar' }
TLClientAction >> onMouseDown [
	^ TLClickInteraction new
		action: self;
		eventType: TLClientEvent mouseDown;
		yourself
]

{ #category : 'sugar' }
TLClientAction >> onMouseEnter [
	^ TLClickInteraction new
		action: self;
		eventType: TLClientEvent mouseEnter;
		yourself
]

{ #category : 'sugar' }
TLClientAction >> onMouseLeave [
	^ TLClickInteraction new
		action: self;
		eventType: TLClientEvent mouseLeave;
		yourself
]

{ #category : 'sugar' }
TLClientAction >> onMouseOut [
	^ TLClientInteraction new
		action: self;
		eventType: TLClientEvent mouseOut;
		yourself
]

{ #category : 'sugar' }
TLClientAction >> onMouseOver [
	^ TLClientInteraction new
		action: self;
		eventType: TLClientEvent mouseOver;
		yourself
]

{ #category : 'sugar' }
TLClientAction >> onMouseUp [
	^ TLClickInteraction new
		action: self;
		eventType: TLClientEvent mouseUp;
		yourself
]

{ #category : 'accessing' }
TLClientAction >> scriptDSL [
	^ scriptDSL
]

{ #category : 'accessing' }
TLClientAction >> scriptDSL: anObject [
	scriptDSL := anObject
]

{ #category : 'accessing' }
TLClientAction >> scriptDSLAsJs [
	^ self scriptDSL 
]
