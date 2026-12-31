"
I represent a category of the demos of `TLDemos`. A demo declares its categories with the pragma `tlFilter:`, whose argument is the `#filterSymbol` of one of my subclasses.

The demo browsers of the connectors, which are in other projects, list my subclasses to let the user filter the demos. Add a subclass to add a category: I have no instance.
"
Class {
	#name : 'TLAbstractDemoFilter',
	#superclass : 'TLObject',
	#category : 'Telescope-Demo-Filters',
	#package : 'Telescope-Demo',
	#tag : 'Filters'
}

{ #category : 'accessing' }
TLAbstractDemoFilter class >> filterSymbol [
	^ self subclassResponsibility 
]

{ #category : 'testing' }
TLAbstractDemoFilter class >> isAbstract [

	^ self == TLAbstractDemoFilter
]
