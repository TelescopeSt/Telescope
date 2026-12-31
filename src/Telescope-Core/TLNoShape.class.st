"
A TLNoShape is an enum value to express that nodes will not have shapes (only label).

"
Class {
	#name : 'TLNoShape',
	#superclass : 'TLSimpleShape',
	#category : 'Telescope-Core-Shape',
	#package : 'Telescope-Core',
	#tag : 'Shape'
}

{ #category : 'accessing' }
TLNoShape class >> polygonPoints [
	"There is no shape to draw"

	^ self shouldNotImplement
]
