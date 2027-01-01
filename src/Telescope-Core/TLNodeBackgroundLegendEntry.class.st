"
I am a dynamic legend entry to describe the background colors of the nodes. I am created by `TLLegend>>#backgroundDescription:forNodes:`.
"
Class {
	#name : 'TLNodeBackgroundLegendEntry',
	#superclass : 'TLDynamicLegendEntry',
	#category : 'Telescope-Core-Model-Legend',
	#package : 'Telescope-Core',
	#tag : 'Model-Legend'
}

{ #category : 'private-connector' }
TLNodeBackgroundLegendEntry >> generateWith: aTLCytoscapeConnector [ 
	^ aTLCytoscapeConnector generateNodeBackgroundLegendEntry: self.
]
