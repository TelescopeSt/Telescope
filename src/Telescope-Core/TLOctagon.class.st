"
A TLOctagon is an enum value for an Octagon.

"
Class {
	#name : 'TLOctagon',
	#superclass : 'TLSimpleShape',
	#category : 'Telescope-Core-Shape',
	#package : 'Telescope-Core',
	#tag : 'Shape'
}

{ #category : 'accessing' }
TLOctagon class >> polygonPoints [
	^ self regularPolygonePointsOfSize: 8
]
