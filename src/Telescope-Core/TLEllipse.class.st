"
A TLEllipse is an enum value for an Ellipse.

"
Class {
	#name : 'TLEllipse',
	#superclass : 'TLSimpleShape',
	#category : 'Telescope-Core-Shape',
	#package : 'Telescope-Core',
	#tag : 'Shape'
}

{ #category : 'accessing' }
TLEllipse class >> polygonPoints [
	"An ellipse is not a polygon"

	^ self shouldNotImplement
]
