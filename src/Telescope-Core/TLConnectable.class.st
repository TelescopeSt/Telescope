"
A TLConnectable is an abstract class for connectable entities.
"
Class {
	#name : 'TLConnectable',
	#superclass : 'TLDrawable',
	#traits : 'TTLConnectable',
	#classTraits : 'TTLConnectable classTrait',
	#category : 'Telescope-Core-Model',
	#package : 'Telescope-Core',
	#tag : 'Model'
}

{ #category : 'testing' }
TLConnectable class >> isAbstract [
	^ self = TLConnectable
]

{ #category : 'adding' }
TLConnectable >> addChild: aTLDrawable [

	"Add a drawable to my children. A simple node has to become a composite node first"

	self subclassResponsibility
]

{ #category : 'accessing' }
TLConnectable >> allConnections [
	^ self subclassResponsibility
]

{ #category : 'connect' }
TLConnectable >> connectIfNotTo: aTLEntity [
	^ self subclassResponsibility
]

{ #category : 'connect' }
TLConnectable >> connectTo: aTLEntity [
	^ self subclassResponsibility
]

{ #category : 'connect' }
TLConnectable >> connectTo: aTLEntity entity: anObject [
	^ self subclassResponsibility
]

{ #category : 'node-style' }
TLConnectable >> nodeLabel: aBlockOrSelector [
	self styleSheet nodeLabel: aBlockOrSelector
]

{ #category : 'connect' }
TLConnectable >> removeAllConnections [
	self allConnections do: #removed
]

{ #category : 'actions' }
TLConnectable >> removed [
	self removeAllConnections.
	super removed
]
