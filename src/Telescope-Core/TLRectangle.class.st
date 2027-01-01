"
A TLRectangle is an enum value for rectangle.

"
Class {
	#name : 'TLRectangle',
	#superclass : 'TLSimpleShape',
	#category : 'Telescope-Core-Shape',
	#package : 'Telescope-Core',
	#tag : 'Shape'
}

{ #category : 'accessing' }
TLRectangle class >> polygonPoints [
	^ self regularPolygonePointsOfSize: 4
]
