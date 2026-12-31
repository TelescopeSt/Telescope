"
A TLShapeInteraction is an interaction that will create a shape next to the drawable. This shape executes the action when it is triggered.

## Variables

### Instance variables

- **shapeTrigger** (`TLShapeTrigger`): the shape displayed next to the drawable, with its style and its interactions.
"
Class {
	#name : 'TLShapeInteraction',
	#superclass : 'TLInteraction',
	#instVars : [
		'shapeTrigger'
	],
	#category : 'Telescope-Core-Interactions',
	#package : 'Telescope-Core',
	#tag : 'Interactions'
}

{ #category : 'secondary-interaction' }
TLShapeInteraction >> addSecondaryInteraction: aTLInteraction [
	self shapeTrigger addSecondaryInteraction: aTLInteraction
]

{ #category : 'generate' }
TLShapeInteraction >> generateWith: aTLConnector on: aTLDrawable targeting: aTargetDrawable [
	aTLConnector generateShapeInteraction: self onDrawable: aTLDrawable targetingDrawable: aTargetDrawable
]

{ #category : 'initialization' }
TLShapeInteraction >> initialize [
	super initialize.
	self shapeTrigger: TLShapeTrigger new
]

{ #category : 'testing' }
TLShapeInteraction >> isGraphicallyRepresented [
	^ true
]

{ #category : 'accessing' }
TLShapeInteraction >> kind [
	^ #shape
]

{ #category : 'interactions' }
TLShapeInteraction >> onClick [
	self shapeTrigger onClick
]

{ #category : 'removing' }
TLShapeInteraction >> removeWith: aConnector forDrawable: aDrawable [ 
	aConnector removeShapeInteraction: self forDrawable: aDrawable
]

{ #category : 'accessing' }
TLShapeInteraction >> shapeTrigger [
	^ shapeTrigger
]

{ #category : 'accessing' }
TLShapeInteraction >> shapeTrigger: aShapeTrigger [
	shapeTrigger := aShapeTrigger.
	aShapeTrigger shapeInteraction: self
]

{ #category : 'updating' }
TLShapeInteraction >> updateWith: aConnector forDrawable: aDrawable [
	aConnector updateShapeInteraction: self forDrawable: aDrawable
]

{ #category : 'interactions' }
TLShapeInteraction >> withMenu: aString [
	self shapeTrigger withMenu: aString
]

{ #category : 'interactions' }
TLShapeInteraction >> withTriggerStyle: aSymbolOrBlockClosure [ 
	self shapeTrigger
		initialStyle: aSymbolOrBlockClosure
]

{ #category : 'updating' }
TLShapeInteraction >> withTriggerStyled: aStyleOrStyleSheetCustomizationBlock thatBecome: anotherStyleOrStyleSheetCustomizationBlock [
	self shapeTrigger
		initialStyle: aStyleOrStyleSheetCustomizationBlock;
		secondStyle: anotherStyleOrStyleSheetCustomizationBlock
]
