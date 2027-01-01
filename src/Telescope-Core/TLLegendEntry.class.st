"
I am an abstract class for legend entries. A legend entry is a part of the legend that describe one variable parameter.
"
Class {
	#name : 'TLLegendEntry',
	#superclass : 'TLDrawable',
	#category : 'Telescope-Core-Model-Legend',
	#package : 'Telescope-Core',
	#tag : 'Model-Legend'
}

{ #category : 'testing' }
TLLegendEntry class >> isAbstract [
	^ self = TLLegendEntry
]

{ #category : 'style' }
TLLegendEntry >> defaultStyle [
	^ #legendEntry
]

{ #category : 'testing' }
TLLegendEntry >> isStatic [
	^ false
]

{ #category : 'private-connector' }
TLLegendEntry >> removeWith: aTLConnector [
	"The connector removes the whole legend, never one of its entries"

	self shouldNotImplement
]

{ #category : 'private-connector' }
TLLegendEntry >> updateWith: aTLConnector [
	"The connector updates the whole legend, never one of its entries"

	self shouldNotImplement
]
