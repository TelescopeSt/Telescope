"
a TLCircle is an enum for circle. It can only be used on connections (On nodes it will be an ellipse depending on width and height)
"
Class {
	#name : 'TLCircle',
	#superclass : 'TLSimpleShape',
	#category : 'Telescope-Core-Shape',
	#package : 'Telescope-Core',
	#tag : 'Shape'
}

{ #category : 'accessing' }
TLCircle class >> polygonPoints [
	"A circle is not a polygon"

	^ self shouldNotImplement
]
