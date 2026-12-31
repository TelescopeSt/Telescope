"
I am a static legend entry to describe the connections that use a style sheet. I am created by `TLLegend>>#description:forConnectionStyle:`.

## Variables

### Instance variables

- **icon** (`String`): an optional icon that represents the style in the legend.
"
Class {
	#name : 'TLStyleSheetLegendEntry',
	#superclass : 'TLStaticLegendEntry',
	#instVars : [
		'icon'
	],
	#category : 'Telescope-Core-Model-Legend',
	#package : 'Telescope-Core',
	#tag : 'Model-Legend'
}

{ #category : 'instance creation' }
TLStyleSheetLegendEntry class >> description: aDescription styleSheet: aStyleSheet [
	^ (self description: aDescription)
		styleSheet:  aStyleSheet;
		yourself
]

{ #category : 'instance creation' }
TLStyleSheetLegendEntry class >> description: aDescription styleSheet: aStyleSheet icon: aString [
	^ (self description: aDescription)
		styleSheet:  aStyleSheet;
		icon: aString;
		yourself
]

{ #category : 'private-connector' }
TLStyleSheetLegendEntry >> generateWith: aTLCytoscapeConnector [ 
	^ aTLCytoscapeConnector  generateTLStyleSheetLegendEntry: self
]

{ #category : 'accessing' }
TLStyleSheetLegendEntry >> icon [
  ^icon
]

{ #category : 'accessing' }
TLStyleSheetLegendEntry >> icon:aString [
  icon:=aString
]
