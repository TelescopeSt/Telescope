"
A TLDemos class is a class regrouping all the demos of Telescope on the class side.

"
Class {
	#name : 'TLDemos',
	#superclass : 'TLObject',
	#category : 'Telescope-Demo-Demos',
	#package : 'Telescope-Demo',
	#tag : 'Demos'
}

{ #category : 'accessing' }
TLDemos class >> allDemoName [
	^ (TLDemos class methods select: [ :m | m protocol = #demos or: [ m protocol = #'*Telescope-Cytoscape' ] ]) sort: [ :m1 :m2 | m1 selector < m2 selector ]
]

{ #category : 'accessing' }
TLDemos class >> allDemoVisualizations [
	^ TLDemos class methods
		select: [ :m | m protocol = #demos or: [ m protocol = #'*Telescope-Cytoscape' ] ]
		thenCollect: [ :m | TLDemos perform: m selector ]
]

{ #category : 'demos support' }
TLDemos class >> connectionArrowsIn: aVisualization from: aSourceEntity to: aTargetEntity label: aString [
	"A connection between new nodes, with a label"

	| connection |
	connection := (aVisualization addNodeFromEntity: aSourceEntity) connectTo: (aVisualization addNodeFromEntity: aTargetEntity).
	connection styleSheet
		connectionLabel: [ aString ];
		connectionLabelSize: 10.
	^ connection
]

{ #category : 'demos' }
TLDemos class >> exampleAdaptNodeWidthFromLabel [
	<script: 'self exampleAdaptNodeWidthFromLabel open'>
	<tlDescription: 'The width of each node is computed from the width of its label, here the first letters of the alphabet.'>
	<tlFilter: #style>
	| visu |
	visu := TLVisualization fromEntities: ((0 to: 26) collect: [ :number | Character alphabet first: number ]).
	visu styleSheet
		nodeLabel: #asString;
		adaptNodeWidthFromLabelWithDefault: 20.
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleAllShapes [
	<script: 'self exampleAllShapes open'>
	<tlDescription: 'All the shapes which the connector offers for the nodes, placed on a circle and named by a legend.'>
	<tlFilter: #style>
	| visualization |
	visualization := TLVisualization new.
	visualization styleSheet
		width: 40;
		height: 40;
		nodeLabel: #displayName.
	visualization layout: TLCircularLayout.
	visualization legend nodeShapeDescription: #displayName forNodes: [ visualization obtain recursively nodes ].
	visualization generator nodesShapesAvailableForConnector do: [ :aSubclass | (visualization addNodeFromEntity: aSubclass) styleSheet shape: aSubclass ].
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleButterflyUsingStyleFunctionnality [
	<script: 'self exampleButterflyUsingStyleFunctionnality open'>
	<tlDescription: 'A butterfly: a main entity with the entities which lead to it at its left and the entities which follow it at its right, the ones at the left having a named style.'>
	<tlFilter: #style>
	<tlFilter: #visuTemplate>
	| butterfly |
	butterfly := TLButterfly new
		mainEntity: 10;
		leftEntities: [ :n | 1 to: n - 1 ];
		rightEntities: (15 to: 20).
	butterfly styleSheet
		shape: TLEllipse;
		width: 40;
		borderWidth: 0.5.
	(butterfly styleSheet > #redBackground)
		backgroundColor: Color red;
		textColor: Color red.
	butterfly > #left addStyle: #redBackground.
	^ butterfly
]

{ #category : 'demos' }
TLDemos class >> exampleChangingLayout [
	<script: 'self exampleChangingLayout open'>
	<tlDescription: 'Click the name of a layout to apply it to the group of the classes: the nodes move to their new places.'>
	<tlFilter: #layout>
	| visu |
	visu := TLVisualization new.
	(visu > #group1) styleSheet
		width: 200;
		height: 50;
		nodeLabel: [ :lay | lay class asString ].
	(visu > #group2) styleSheet
		width: 30;
		height: 30;
		shape: TLRhomboid.
	(visu > #group1)
		layout: TLLinearLayout topToBottom;
		addNodesFromEntities:
			{(TLLinearLayout angle: 90).
			(TLTreeLayout angle: 180).
			TLCircularLayout new};
		addInteraction: (TLCustomAction block: [ :aNode | visu > #group2 layout: aNode entity ]) onClick.
	(visu > #group2)
		addNodesFromEntities: SequenceableCollection withAllSubclasses;
		connectFollowingProperty: #superclass;
		addInteraction: TLPopUpAction onMouseOver;
		layout: TLCircularLayout.
	visu layout: TLLinearLayout leftToRight.
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleCompositeExploringHierarchy [
	<script: 'self exampleCompositeExploringHierarchy open'>
	<tlDescription: 'The subclasses of Collection as composite nodes which contain their own subclasses. Click a composite node to expand or collapse it.'>
	<tlFilter: #layout>
	<tlFilter: #composite>
	| visualization |
	visualization := TLVisualization new.
	visualization nodeCreationStrategy
		beRecursive;
		compositeProperty: #subclasses.
	visualization styleSheet
		childrenLayout:
			((TLLinearLayout maximumDimension: 1200)
				horizontalGap: 30;
				verticalGap: 60;
				yourself);
		nodeLabel: #asString;
		nodeLabelPosition: [ :e :n | 
			n hasChildrenToDisplay
				ifTrue: [ #bottom ]
				ifFalse: [ #inside ] ];
		width: 250;
		compositeExpandedByDefault: true;
		backgroundColor: [ :class | 
			class subclasses isNotEmpty
				ifTrue: [ MDLColor teal alpha: 0.3 ]
				ifFalse: [ MDLColor white ] ].
	visualization addNodeFromEntity: Collection.
	(visualization addInteraction: TLExpandCollapseCompositeNodeAction onCompositeNodeWithChildren onClick) propagateToChildren.
	^ visualization
]

{ #category : 'not working demos' }
TLDemos class >> exampleCompositeNodeWithLabelInsideInButterfly [

	<script: 'self exampleCompositeNodeWithLabelInsideInButterfly open'>
	<tlDescription: 'A butterfly whose nodes are composite nodes with their label inside, each one with a trigger to expand and collapse it.'>
	<tlFilter: #composite>
	<tlFilter: #visuTemplate>
	| butterfly |
	butterfly := TLButterfly new
		             mainEntity: 10;
		             leftEntities: [ :n | 1 to: n - 1 ];
		             rightEntities: (15 to: 20).
	butterfly nodeCreationStrategy compositeProperty: [ :n |
			{
				(n - 100).
				(n + 100) } ].
	butterfly addCompositeDefaultCollapseInteraction.
	^ butterfly
]

{ #category : 'demos' }
TLDemos class >> exampleConnectAction [
	<script: 'self exampleConnectAction open'>
	<tlDescription: 'Move the mouse over a node: it is connected to all the other nodes until the mouse leaves it.'>
	<tlFilter: #interaction>
	| visu |
	(visu := TLVisualization fromEntities: (1 to: 40)) nodeLabel: #asString.
	(visu styleSheet > #connectDemo)
		color: Color orange;
		width: 2.
	visu
		addInteraction:
			((TLConnectAction property: [ :n | (1 to: 40) copyWithout: n ] context: visu allNodes)
				connectToOrigin: #even;
				connectionStyle: #connectDemo;
				yourself) onMouseOver.
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleConnectionArrows [

	<script: 'self exampleConnectionArrows open'>
	<tlDescription: 'Connections with arrows at their start, at their middle and at their end, from the substyles base, middle and middleReversed of their style.'>
	<tlFilter: #style>
	| visualization segments |
	visualization := TLVisualization new.
	visualization styleSheet
		width: 40;
		height: 40;
		nodeLabel: #yourself;
		layout: ((TLLinearLayout perLine: 2)
				 horizontalGap: 160;
				 verticalGap: 40;
				 yourself).
	"The head is at the end of a connection. The arrows at its start (base) and at its middle are drawn when their substyle has a shape"
	(self
		 connectionArrowsIn: visualization
		 from: 1
		 to: 2
		 label: 'base') styleSheet > #base shape: TLTriangle.
	(self
		 connectionArrowsIn: visualization
		 from: 3
		 to: 4
		 label: 'middle') styleSheet > #middle shape: TLTriangle.
	(self
		 connectionArrowsIn: visualization
		 from: 5
		 to: 6
		 label: 'middleReversed') styleSheet > #middleReversed shape: TLTriangle.
	"They can have another shape and color, and follow the curves"
	segments := self
		            connectionArrowsIn: visualization
		            from: 7
		            to: 8
		            label: 'segments'.
	segments styleSheet
		curveStyle: TLSegmentsCurve;
		color: Color darkGray.
	(segments styleSheet > #middle)
		shape: TLCircle;
		color: Color red.
	(segments styleSheet > #base)
		shape: TLDiamond;
		color: Color blue.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleConnectionStyle [

	<script: 'self exampleConnectionStyle open'>
	<tlDescription: 'One connection for each shape which can be the head of a connection, and a connection with segments which turn.'>
	<tlFilter: #style>
	<tlFilter: #group>
	| visualization lastNode |
	visualization := TLVisualization new.
	visualization layout gap: 150.
	visualization generator connectionHeadShapesAvailableForConnector doWithIndex: [ :aShape :i |
			| node1 node2 connection |
			node1 := visualization > #group1 addNodeFromEntity: i.
			node2 := visualization > #group2 addNodeFromEntity: i.
			connection := node1 connectTo: node2.
			connection styleSheet > #head shape: aShape.
			connection styleSheet
				connectionLabel: [ aShape asString ];
				connectionLabelSize: 10 ].
	"The second group has one more node: its last node is not on the row of the last node of the first group, so the segments of their connection have a turn"
	visualization > #group2 addNodeFromEntity: 'more'.
	lastNode := visualization > #group1 addNodeFromEntity: 'last'.
	(lastNode connectTo: (visualization > #group2 addNodeFromEntity: 'last')) styleSheet
		curveStyle: TLSegmentsCurve;
		connectionLabel: [ 'segments' ];
		connectionLabelSize: 10.
	visualization > #group1 layout: TLLinearLayout topToBottom.
	visualization > #group2 layout: TLLinearLayout topToBottom.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleConnectionsCustomization [
	<script: 'self exampleConnectionsCustomization open'>
	<tlDescription: 'Connections of different colors from one node to the nodes of another group.'>
	<tlFilter: #style>
	<tlFilter: #group>
	| visualization source group2 |
	visualization := TLVisualization new.
	source := visualization > #group1 addNodeFromEntity: #source.
	group2 := visualization > #group2.
	{(1 -> #red).
	(2 -> #green).
	(3 -> #blue).
	(4 -> #yellow)} do: [ :asso | (source connectTo: (group2 addNodeFromEntity: asso key)) styleSheet color: (MDLColor tint: asso value) ].
	group2 layout: TLLinearLayout topToBottom.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleCustomAndReversibleCustomActions [
	"A custom action is done each time its interaction occurs. A custom action with a reverse block is also reversed: on a mouse over, the block is evaluated when the mouse enters the node and the reverse block when the mouse leaves it"

	<script: 'self exampleCustomAndReversibleCustomActions open'>
	<tlDescription:
	'Click a node to select it or to unselect it with a red border (custom action). Move the mouse over a node to color it in yellow until the mouse leaves it (custom action with a reverse block).'>
	<tlFilter: #interaction>
	<tlFilter: #style>
	| visualization selected |
	selected := Set new.
	visualization := TLVisualization fromEntities: #( 'Alice' 'Bob' 'Carol' ).
	visualization layout: (TLLinearLayout leftToRight
		 gap: 100;
		 yourself).
	visualization styleSheet
		shape: TLEllipse;
		width: 60;
		height: 60;
		backgroundColor: Color lightBlue;
		borderColor: Color black;
		nodeLabel: #asString position: #top.
	visualization addInteractions: {
		(TLCustomAction block: [ :node |
			 (selected includes: node entity)
				 ifTrue: [
					 selected remove: node entity.
					 node styleSheet
						 borderColor: Color black;
						 borderWidth: 1 ]
				 ifFalse: [
					 selected add: node entity.
					 node styleSheet
						 borderColor: Color red;
						 borderWidth: 4 ].
			 node requireUpdate ]) onClick.
		(TLCustomAction
			 block: [ :node |
				 node backgroundColor: Color yellow.
				 node requireUpdate ]
			 reverseBlock: [ :node |
				 node backgroundColor: Color lightBlue.
				 node requireUpdate ]) onMouseOver }.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleCustomMultiChoiceAction [
	<script: 'self exampleCustomMultiChoiceAction open'>
	<tlDescription: 'Right click a node and choose an item in the submenu of the menu: the node and the choice are written on the Transcript.'>
	<tlFilter: #interaction>
	| visu |
	visu := TLVisualization fromEntities: #(Henry John Catherine Paule Isabel).
	visu layout gap: 40.
	visu styleSheet nodeLabel: #asString position: #top.

	"Print on Transcript selected node and selected item in the menu obtains from a right click."
	visu
		addInteraction:
			((TLCustomWithParameterAction
				block: [ :node :choice | 
					Transcript
						show: node entity asString;
						show: ' wants ';
						show: choice;
						cr ]) withMultipleChoices: [ :aNode | #('french fries' 'potatoes' 'mashed potatoes' 'baked potatoes') ] menu: 'Choose your dish').
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleCycleDependencies [
	<script: 'self exampleCycleDependencies open'>
	<tlDescription: 'The classes of Telescope with their dependencies, the cycles of dependencies being highlighted.'>
	<tlFilter: #visuTemplate>

	^ TLCycleDependencies new
		entities: TLDrawable withAllSubclasses;
		property: [ :each | (OrderedCollection with: each allSubclasses with: each superclass) flattened ];
		widthBlock: [ :each | each instVarNames size * 3 max: 5 ];
		heightBlock: [ :each | each numberOfMethods / 2 max: 5 ];
		yourself
]

{ #category : 'demos' }
TLDemos class >> exampleDistributionMap [
	<script: 'self exampleDistributionMap open'>
	<tlDescription: 'A distribution map of the methods of the classes of Telescope, colored by their number of arguments: a pop up gives the name of a method.'>
	<tlFilter: #visuTemplate>
	^ (TLDistributionMap
		containerEntities: TLObject withAllSubclasses
		innerEntities: #methods
		property: #numArgs)
		innerEntitiesPopupBlock: [ :method | method name , ' have ' , method numArgs asString , ' arguments' ];
		yourself
]

{ #category : 'demos' }
TLDemos class >> exampleDistributionMapAbstractMethodsCollection [
	<script: 'self exampleDistributionMapAbstractMethodsCollection open'>
	<tlDescription: 'A distribution map of the methods of the drawables of Telescope, colored by whether the method is abstract.'>
	<tlFilter: #visuTemplate>
	^ (TLDistributionMap
		containerEntities: TLDrawable withAllSubclasses
		innerEntities: #methods
		property: #isAbstract)
		innerEntitiesPopupBlock: [ :method | method name asString ];
		propertySortingBlock: [ :boolean1 :boolean2 | boolean1 ];
		yourself
]

{ #category : 'demos' }
TLDemos class >> exampleDropAndDoubleClick [
	"Drag a person and drop it on a task to assign it: the task gets the person which was dropped on it, the person goes back to its place and the assignment is a connection. A double click on a person takes its assignments back"

	<script: 'self exampleDropAndDoubleClick open'>
	<tlDescription: 'Drag a person and drop it on a task to assign it: the person goes back to its place and a connection is added. A double click on a person takes its assignments back.'>
	<tlFilter: #interaction>
	<tlFilter: #group>
	| visualization |
	visualization := TLVisualization new.
	visualization layout: (TLLinearLayout leftToRight
			 gap: 250;
			 yourself).
	visualization styleSheet nodeLabel: #asString position: #top.
	(visualization > #people)
		layout: (TLLinearLayout topToBottom
				 gap: 40;
				 yourself);
		addNodesFromEntities: #( 'Alice' 'Bob' 'Carol' );
		addInteraction: (TLCustomAction block: [ :person | person outgoingConnections asArray do: #removed ]) onDoubleClick.
	(visualization > #people) styleSheet
		shape: TLEllipse;
		width: 40;
		height: 40.
	(visualization > #tasks)
		layout: (TLLinearLayout topToBottom
				 gap: 40;
				 yourself);
		addNodesFromEntities: #( 'Write' 'Test' 'Review' );
		addInteraction: (TLCustomWithParameterAction block: [ :task :person |
					 (person outgoingConnections anySatisfy: [ :connection | connection toNode == task ]) ifFalse: [ person connectTo: task ].
					 person parent requireUpdateAndLayoutApplication ]) onDrop.
	(visualization > #tasks) styleSheet
		shape: TLRectangle;
		width: 80;
		height: 40.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleExpandCollapseNodesAction [
	<script: 'self exampleExpandCollapseNodesAction open'>
	<tlDescription: 'Click a node to expand it with ten children, whose numbers start with its own, and click it again to collapse it.'>
	<tlFilter: #interaction>
	<tlFilter: #layout>
	| visu |
	(visu := TLVisualization fromEntities: (1 to: 9))
		layout:
			(TLTreeLayout new
				useOutgoingLinks;
				leavesGap: 40;
				levelGap: 20;
				yourself);
		addInteraction: (TLExpandCollapseNodesAction property: [ :n | (0 to: 9) collect: [ :i | n * 10 + i ] ]) onClick.
	visu styleSheet nodeLabel: #asString.
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleFLowControl [
	<script: 'self exampleFLowControl open'>
	<tlDescription: 'A flow graph of blocks which follow each other, each block being placed at its distance from the first one. A pop up gives the title of a block.'>
	<tlFilter: #visuTemplate>

	| a b c d e f g visu |
	a := TLBasicBlock title: 'a'.
	b := TLBasicBlock title: 'b'.
	c := TLBasicBlock title: 'c'.
	d := TLBasicBlock title: 'd'.
	e := TLBasicBlock title: 'e'.
	f := TLBasicBlock title: 'f'.
	g := TLBasicBlock title: 'g'.
	
	a next: { b. c . f }.
	b next: { d }.
	c next: { d. e }.
	d next: { g }.
	e next: { f }.
	f next: { g }.
	
	visu := TLFlowGraph new
		entryPoint: a;
		nextProperty: #next.
	visu addInteraction: (TLPopUpAction text: #title) onMouseOver.
	visu styleSheet nodeLabel: #title.
	 ^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleGradient [
	<script: 'self exampleGradient open'>
	<tlDescription: 'Two groups of nodes whose colors come from gradients: from red to green by the number of the node, and from white to black.'>
	<tlFilter: #style>
	| visu |
	visu := TLVisualization new.
	visu > #color addNodesFromEntities: (1 to: 60).
	(visu > #color) styleSheet
		backgroundColor:
			((MDLColor red property: #yourself gradientAt: 5)
				to: MDLColor orange at: 15;
				to: MDLColor yellow at: 30;
				to: MDLColor green at: 50).
	visu > #gray addNodesFromEntities: (1 to: 10).
	(visu > #gray) styleSheet backgroundColor: ((MDLColor white property: #yourself gradientAt: 1) to: MDLColor black at: 10).
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleHideAndShowConnections [
	<script: 'self exampleHideAndShowConnections open'>
	<tlDescription: 'Click the node to hide its connection to the first node and to show its connection to the third one, and click it again to do the opposite.'>
	<tlFilter: #interaction>
	| visualization secondNode firstNode thirdNode connection connection2 |
	visualization := TLVisualization new.
	visualization layout gap: 50.
	firstNode := visualization addNodeFromEntity: 2.
	secondNode := visualization addNodeFromEntity: 1.
	secondNode styleSheet nodeLabel: 'Click on me!' position: #top.
	thirdNode := visualization addNodeFromEntity: 3.
	connection := secondNode connectTo: firstNode.
	connection2 := secondNode connectTo: thirdNode.
	connection2 hide.
	visualization
		addInteractions:
			{(TLHideAction on: connection) onClick.
			(TLShowAction on: connection2) onClick}.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleHideAndShowNode [
	<script: 'self exampleHideAndShowNode open'>
	<tlDescription: 'Click the node to hide the first node and to show the third node, and click it again to do the opposite.'>
	<tlFilter: #interaction>
	| visualization secondNode firstNode thirdNode |
	visualization := TLVisualization new.
	visualization layout gap: 50.
	firstNode := visualization addNodeFromEntity: 2.
	secondNode := visualization addNodeFromEntity: 1.
	secondNode styleSheet nodeLabel: 'Click on me!' position: #top.
	thirdNode := visualization addNodeFromEntity: 3.
	thirdNode hide.
	secondNode
		addInteractions:
			{(TLHideAction on: firstNode) onClick.
			(TLShowAction on: thirdNode) onClick}.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleHighlightElements [
	<script: 'self exampleHighlightElements open'>
	<tlDescription: 'Move the mouse over a node to highlight it and its connections. A click closes the visualization and opens a new one with that node only.'>
	<tlFilter: #interaction>
	<tlFilter: #style>
	| visualization highlightInteraction |
	visualization := TLVisualization fromEntities: ($a to: $z).
	highlightInteraction := (TLStyleCustomizationAction
		custom: [ :style | 
			style
				borderColor: Color red lighter;
				color: Color red lighter ]) onMouseOver.
	visualization
		addInteractions:
			{highlightInteraction.
			(TLCustomAction
				block: [ :drawable | 
					visualization close.
					TLVisualization new
						addNodeFromEntity: drawable entity;
						open ]) onClick}.
	visualization layout: TLCircularLayout new.	
	"By default connections do not inherit interactions so I have to define it"
	(visualization 
		connectFollowingProperty: [ :aChar | (1 to: (0 to: 3) atRandom) collect: [ :i | (($a to: $z) copyWithout: aChar) atRandom ] ]) addInteraction: highlightInteraction.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleLabelWrap [
	<script: 'self exampleLabelWrap open'>
	<tlDescription: 'The ways to display a long label: not wrapped, wrapped by words, wrapped every eight characters, and cut with an ellipsis.'>
	<tlFilter: #style>
	| visualization noWrap automaticWrap forcedWrap ellipsis |
	visualization := TLVisualization new.
	visualization styleSheet
		width: 40;
		height: 40;
		layout:
			((TLLinearLayout perLine: 2)
				gap: 200;
				yourself);
		nodeLabel: #yourself position: #top.
	noWrap := visualization addNodeFromEntity: 'This is a node without wrap'.
	automaticWrap := visualization addNodeFromEntity: 'This is a node with an automatic wrap'.
	automaticWrap styleSheet
		nodeLabelWrap: 'wrap';
		nodeLabelMaxWidth: 100.
	forcedWrap := visualization addNodeFromEntity: 'ThisIsANodeWithAForcedWrap'.
	forcedWrap styleSheet
		nodeLabelWrap: 'wrap';
		nodeLabelMaxWidth: 100;
		nodeLabel: [ :string | string insertLineReturnEvery: 8 ].
	ellipsis := visualization addNodeFromEntity: 'This is a node with an ellipsed label blablablablablabla'.
	self flag: #todo. "It is possible this one does not work yet since it require a more recent cytoscape that what we have."
	ellipsis styleSheet
		nodeLabelWrap: 'ellipsis';
		nodeLabelMaxWidth: 250.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleLayoutsAngle [
	<script: 'self exampleLayoutsAngle open'>
	<tlDescription: 'A grid of nodes whose angle is turned when you click a node: the angle is the number of the node, from 0 to 359 degrees.'>
	<tlFilter: #layout>
	| visualization |
	visualization := TLVisualization fromEntities: (0 to: 359).
	visualization layout: ((TLLinearLayout maximumDimension: 300) angle: 360 atRandom).
	visualization styleSheet backgroundColor: ((MDLColor red property: #yourself gradientAt: 0) to: MDLColor yellow at: 360).
	visualization
		addInteraction:
			(TLCustomAction
				block: [ :node | 
					visualization layout angle: node entity.
					visualization requireLayoutApplication ]) onClick.
	visualization addInteraction: (TLPopUpAction text: [ :e | 'Turn to an angle of ', e asString , '°' ]) onMouseOver.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleLegend [
	"The legend describes how the nodes look: their height and width, a gradient of colors, the colors, the borders and the shapes which depend on the number of the node, and the color of the node under the mouse"

	<script: 'self exampleLegend open'>
	<tlDescription: 'A hundred nodes whose height, width, colors, borders and shapes depend on their number, described by a legend which also follows the color of the node under the mouse.'>
	<tlFilter: #legend>
	| visualization gradient |
	visualization := TLVisualization fromEntities: (1 to: 100).
	gradient := (MDLColor yellow property: #yourself gradientAt: 1)
		            to: MDLColor red at: 100;
		            yourself.
	visualization styleSheet
		backgroundColor: [ :number |
				number \\ 10 = 0
					ifTrue: [ MDLColor teal ]
					ifFalse: [ gradient value: number ] ];
		borderColor: [ :number |
				number isPrime
					ifTrue: [ Color blue ]
					ifFalse: [ Color black ] ];
		shape: [ :number |
				number even
					ifTrue: [ TLRectangle ]
					ifFalse: [ TLEllipse ] ].
	visualization addInteraction: (TLStyleCustomizationAction custom: [ :style | style backgroundColor: Color orange ]) onMouseOver.
	visualization legend
		descriptionForHeight: 'Text explaining height';
		descriptionForWidth: 'Text explaining width';
		description: 'Value' forGradient: gradient;
		backgroundDescription: [ :number |
				number \\ 10 = 0
					ifTrue: [ 'Multiple of 10' ]
					ifFalse: [ 'Other' ] ]
		forNodes: [ visualization allNodes ];
		borderColorDescription: [ :number |
				number isPrime
					ifTrue: [ 'Prime' ]
					ifFalse: [ 'Not prime' ] ]
		forNodes: [ visualization allNodes ];
		nodeShapeDescription: [ :number |
				number even
					ifTrue: [ 'Even' ]
					ifFalse: [ 'Odd' ] ]
		forNodes: [ visualization allNodes ];
		description: 'Under the mouse' forColor: Color orange.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleLineStyle [
	<script: 'self exampleLineStyle open'>
	<tlDescription: 'Every line style, for the borders of the nodes of the first group and for the connections to the second group.'>
	<tlFilter: #style>
	<tlFilter: #group>
	| visualization |
	visualization := TLVisualization new.
	visualization layout gap: 150.
	TLLineStyle allSubclasses
		doWithIndex: [ :aShape :i | 
			| node connection |
			node := visualization > #group1 addNodeFromEntity: i.
			node styleSheet borderStyle: aShape.
			connection := node connectTo: (visualization > #group2 addNodeFromEntity: i).
			connection styleSheet
				connectionLineStyle: aShape;
				connectionLabel: [ aShape asString ];
				connectionLabelSize: 6 ].
	visualization > #group1 layout: TLLinearLayout topToBottom.
	visualization > #group2 layout: TLLinearLayout topToBottom.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleMovingNodeChangeEntity [
	<script: 'self exampleMovingNodeChangeEntity open'>
	<tlDescription: 'Drag a node and drop it: its entity becomes its new position, which its label shows, and it keeps that place.'>
	<tlFilter: #interaction>
	| visu |
	visu := TLVisualization fromEntities: ((1 to: 5) collect: [ :i | (i * 20) @ (i * 20) ]).
	visu
		addInteractions:
			{(TLCustomWithParameterAction block: [ :node :position | node entity: position x asInteger @ position y asInteger ]) onMove.
			TLMemorizeNodePositionAction onMove}.
	visu styleSheet
		nodeLabel: #asString position: #top;
		labelSize: 8.
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleMovingNodeToAnotherGroup [
	<script: 'self exampleMovingNodeToAnotherGroup open'>
	<tlDescription: 'Click a node to move it to the other group: the nodes of both groups are placed again.'>
	<tlFilter: #group>
	<tlFilter: #interaction>

	| visualization |
	visualization := TLVisualization new.
	visualization styleSheet nodeLabel: #asString.
	visualization > #group1
		layout: TLLinearLayout topToBottom;
		addNodesFromEntities: ($a to: $d);
		addInteraction: (TLMoveConnectableAction destination: visualization > #group2) onClick;
		addInteraction: (TLStyleCustomizationAction custom: [:style | style backgroundColor: Color red]) onMouseOver.
	visualization > #group2
		layout: TLLinearLayout topToBottom;
		addNodesFromEntities: ($e to: $h);
		addInteraction: (TLMoveConnectableAction destination: visualization > #group1) onClick;
		addInteraction: (TLStyleCustomizationAction custom: [:style | style backgroundColor: Color blue]) onMouseOver.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleMovingNodeToFirstPosition [
	<script: 'self exampleMovingNodeToFirstPosition open'>
	<tlDescription: 'Click a node to move it to the first position of the column, and move the mouse over a node to color it in red.'>
	<tlFilter: #interaction>
	| visualization |
	visualization := TLVisualization fromEntities: ($a to: $f).
	visualization styleSheet nodeLabel: #asString.
	visualization
		layout: TLLinearLayout topToBottom;
		addInteraction: (TLCustomAction block: [ :aNode | visualization moveToFirstPosition: aNode ]) onClick;
		addInteraction: (TLStyleCustomizationAction custom: [ :style | style backgroundColor: Color red ]) onMouseOver.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleNameCloud [
	<script: 'self exampleNameCloud open'>
	<tlDescription: 'The words used in the selectors of the methods of Telescope, bigger when they are more frequent.'>
	<tlFilter: #visuTemplate>
	^ TLNameCloud new
		entities: (TLDrawable withAllSubclasses flatCollect: #methods);
		nameProperty: #selector;
		yourself
]

{ #category : 'demos' }
TLDemos class >> exampleNodeLabelPosition [
	<script: 'self exampleNodeLabelPosition open'>
	<tlDescription: 'The nine positions of the label of a node around it: top, center and bottom, at the left, in the center and at the right.'>
	<tlFilter: #style>
	| visu |
	visu := TLVisualization new.
	#(top center bottom) do: [ :vert | #(left center right) do: [ :hor | visu addNodeFromEntity: vert -> hor ] ].
	visu layout: (TLLinearLayout gap: 50 perLine: 3).
	visu styleSheet
		nodeLabel: #asString
		position: [ :each | 
			TLPosition new
				horizontal: each value;
				vertical: each key;
				yourself ].
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleNodeSizeFromEntity [

	<script: 'self exampleNodeSizeFromEntity open'>
	<tlDescription: 'Nodes whose height depends on the vowels of their word and whose width depends on its consonants, with a legend which explains it and a shape which depends on the length of the word.'>
	<tlFilter: #style>
	<tlFilter: #legend>
	| visualization shapes |
	visualization := TLVisualization fromEntities: #( 'sky' 'banana' 'rhythm' 'education' 'strengths' 'aeiou' 'bcdfg' 'telescope' 'queue' 'bloc' 'programming' 'oo' ).
	shapes := {
		          TLRectangle.
		          TLEllipse.
		          TLDiamond.
		          TLHexagon.
		          TLTriangle.
		          TLPentagon }.
	visualization styleSheet
		nodeLabel: #yourself position: #top;
		layout: ((TLLinearLayout perLine: 4)
				 gap: 50;
				 yourself);
		height: [ :word | 10 + ((word count: #isVowel) * 8) ];
		width: [ :word | 10 + ((word count: [ :character | character isLetter and: [ character isVowel not ] ]) * 6) ];
		shape: [ :word | shapes at: word size \\ shapes size + 1 ].
	visualization legend
		descriptionForHeight: 'Eight pixels per vowel of the word';
		descriptionForWidth: 'Six pixels per consonant of the word'.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> examplePackageHierarchy [
	<script: 'self examplePackageHierarchy open'>
	<tlDescription: 'The hierarchy of the classes of Telescope, drawn as packages whose width depends on their number of methods and whose height depends on their number of instance variables.'>
	<tlFilter: #visuTemplate>
	^ TLPackageHierarchy new
		entities: TLDrawable withAllSubclasses;
		nameProperty: #name;
		property: #superclass;
		widthProperty: #numberOfMethods;
		heightProperty: #instSize;
		yourself
]

{ #category : 'demos' }
TLDemos class >> examplePathBuilder [
	<script: 'self examplePathBuilder open'>
	<tlDescription: 'Build a path from a number: click it to see the numbers before and after it, and right click one to keep it in the path.'>
	<tlFilter: #visuTemplate>
	^ TLPathBuilder new
		origin: 42;
		incomingBlock: [ :aNumber | aNumber to: aNumber + 10 ];
		outgoingBlock: [ :aNumber | aNumber - 11 to: aNumber - 1 ];
		yourself
]

{ #category : 'demos' }
TLDemos class >> examplePopUp [
	"The nodes of the first group show their pop up while the mouse is over them, the nodes of the second one when they are clicked, and hide it with another click. The position of the pop up is the position of the node in its group"

	<script: 'self examplePopUp open'>
	<tlDescription: 'Pop ups at the nine positions around a node: while the mouse is over a node of the first group, and after a click on a node of the second group.'>
	<tlFilter: #interaction>
	| visu position |
	visu := TLVisualization new.
	visu layout: (TLLinearLayout leftToRight
			 gap: 150;
			 yourself).
	#( top center bottom ) do: [ :vert |
			#( left center right ) do: [ :hor |
					visu > #mouseOver addNodeFromEntity: vert -> hor.
					visu > #click addNodeFromEntity: vert -> hor ] ].
	visu > #mouseOver layout: (TLLinearLayout perLine: 3).
	visu > #click layout: (TLLinearLayout perLine: 3).
	(visu > #click) styleSheet backgroundColor: MDLColor lightBlue.
	position := [ :each |
		            TLPosition new
			            horizontal: each value;
			            vertical: each key;
			            yourself ].
	visu > #mouseOver addInteraction: (TLPopUpAction text: #asString position: position) onMouseOver.
	visu > #click addInteraction: (TLPopUpAction text: #asString position: position) onClick.
	^ visu
]

{ #category : 'demos' }
TLDemos class >> exampleProjectMap [
	<script: 'self exampleProjectMap open'>
	<tlDescription: 'The projects which a Metacello version depends on, here the ones of Iceberg.'>
	<tlFilter: #visuTemplate>
	
	"With configuration TLProjectMap version: ConfigurationOfTelescope project development"
	
	^ TLProjectMap version: BaselineOfIceberg project version
]

{ #category : 'demos' }
TLDemos class >> exampleRecursiveCompositeNode [
	<script: 'self exampleRecursiveCompositeNode open'>
	<tlDescription: 'A butterfly of the classes of Telescope with composite nodes: a class contains the classes which depend on it, which contain their methods. Click to expand or collapse, and use the menu to inspect or browse.'>
	<tlFilter: #interaction>
	<tlFilter: #style>
	<tlFilter: #composite>
	<tlFilter: #visuTemplate>
	| visualization |
	visualization := TLButterfly new
		mainEntity: TLDrawable;
		leftEntities: #superclass;
		rightEntities: #subclasses.
	(visualization childrenProperty: #dependentClasses) childrenProperty: #methods.
	visualization styleSheet
		shape: TLRectangle;
		nodeLabel: #name position: #inside.
	(visualization styleSheet > #children)
		layout: TLLinearLayout topToBottom;
		nodeLabel: #name position: #inside;
		backgroundColor: Color white.
	visualization
		addInteraction: TLExpandCollapseCompositeNodeAction onCompositeNodeWithChildren onClick propagateToChildren;
		addInteraction: (TLInspectAction withMenu: 'Inspect');
		addInteraction: ((TLCustomAction block: [ :node | node entity browse ] condition: [ :node | node entity numberOfMethods < 5 ]) withMenu: 'Browse').
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleSimpleConnections [

	<script: 'self exampleSimpleConnections open'>
	<tlDescription: 'Connections between nodes of different shapes: a line, arcs for connections in both directions, direct lines, segments with right angles, a thick red line and a loop.'>
	<tlFilter: #style>
	| visualization nodes |
	visualization := TLVisualization new.
	visualization styleSheet
		width: 40;
		height: 40;
		nodeLabel: #yourself;
		layout: ((TLLinearLayout perLine: 3)
				 gap: 80;
				 yourself).
	nodes := (1 to: 6) collect: [ :entity | visualization addNodeFromEntity: entity ].
	"Different shapes, to see the connections meet the border of each of them"
	{
		TLEllipse.
		TLDiamond.
		TLHexagon.
		TLTriangle.
		TLStar.
		TLRhomboid } with: nodes do: [ :shape :node | node styleSheet shape: shape ].
	(nodes at: 1) connectTo: (nodes at: 2).
	(nodes at: 1) connectTo: (nodes at: 4).
	(nodes at: 2) connectTo: (nodes at: 5).
	"The default curve style is Bezier: a line, unless other connections join the same nodes. Then they are arcs which do not overlap"
	((nodes at: 2) connectTo: (nodes at: 3)) styleSheet
		connectionLabel: [ 'bezier' ];
		connectionLabelSize: 10.
	((nodes at: 3) connectTo: (nodes at: 2)) styleSheet
		connectionLabel: [ 'bezier' ];
		connectionLabelSize: 10.
	"Segments have right angles"
	((nodes at: 3) connectTo: (nodes at: 5)) styleSheet
		curveStyle: TLSegmentsCurve;
		connectionLabel: [ 'segments' ];
		connectionLabelSize: 10.
	"Direct lines stay lines, even when there are connections in both directions"
	{
		((nodes at: 4) connectTo: (nodes at: 5)).
		((nodes at: 5) connectTo: (nodes at: 4)) } do: [ :connection |
			connection styleSheet
				curveStyle: TLDirectCurve;
				connectionLabel: [ 'direct' ];
				connectionLabelSize: 10 ].
	((nodes at: 3) connectTo: (nodes at: 6)) styleSheet
		color: Color red;
		width: 3.
	"A node connected to itself has a loop, whatever the curve style"
	((nodes at: 1) connectTo: (nodes at: 1)) styleSheet
		connectionLabel: [ 'self' ];
		connectionLabelSize: 10.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleSortingChildren [
	<script: 'self exampleSortingChildren open'>
	<tlDescription: 'The methods of the classes of Telescope as children of composite nodes, sorted by their number of arguments, with a color and a width which depend on it.'>
	<tlFilter: #composite>
	| visualization |
	visualization := TLVisualization new.
	
	visualization nodeCreationStrategy
		compositeProperty: [ :entity | entity methods ];
		compositeChildrenLayout: (TLLinearLayout gap: 50 ratio: 16 / 9);
		childrenSortingStrategy:
			((TLPropertyBasedStrategy onProperty: [ :method | method numArgs ])
				descending;
				yourself).
				
	visualization addNodesFromEntities: TLConnectable withAllSubclasses.
	
	visualization styleSheet
		layout: (TLLinearLayout gap: 200 ratio: 16 / 9);
		nodeLabel: #asString position: #top;
		compositeExpandedByDefault: true;
		backgroundColor: [ :class | MDLColor transparent ].
	(visualization styleSheet > #node)
		nodeLabel: #selector position: #top;
		width: [ :method | method numArgs * 30 + 30 ];
		backgroundColor: [ :method | (Color wheel: 10) at: method numArgs + 1 ].
		
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleSystemComplexity [
	<script: 'self exampleSystemComplexity open'>
	<tlDescription: 'The subclasses of Collection as a system complexity view: the height of a class is its number of methods, its width its number of instance variables and its darkness its lines of code.'>
	<tlFilter: #visuTemplate>
	| visualization |
	visualization := TLSystemComplexity new
		root: Collection;
		property: #subclasses.
	visualization addInteraction: TLPopUpAction onMouseOver.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleSystemComplexityInContainer [
	<script: 'self exampleSystemComplexityInContainer open'>
	<tlDescription: 'The system complexity of the subclasses of Collection, grouped by the package of each class.'>
	<tlFilter: #visuTemplate>
	| visualization |
	visualization := TLSystemComplexity new
		root: Collection;
		property: #subclasses;
		container: #package.
	visualization addInteraction: (TLPopUpAction text: [ :entity | entity name ]) onMouseOver propagateToChildren.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleSystemComplexityMultipleRoots [

	<script: 'self exampleSystemComplexityMultipleRoots open'>
	<tlDescription: 'The system complexity view for several roots at once: SequenceableCollection and all its subclasses.'>
	<tlFilter: #visuTemplate>
	| visualization |
	visualization := TLSystemComplexityMultipleRoots new
		                 roots: SequenceableCollection withAllSubclasses;
		                 widthBlock: [ :each | each instanceVariables size * 10 + 5 ];
		                 heightBlock: [ :each | each numberOfMethods * 3 + 5 ];
		                 backgroundColorBlock: #linesOfCode;
		                 property: #subclasses;
		                 scopeBlock: #yourself.
	visualization addInteraction: TLPopUpAction onMouseOver.
	^ visualization
]

{ #category : 'demos' }
TLDemos class >> exampleTakeAllSpace [

	<script: 'self exampleTakeAllSpace open'>
	<tlDescription: 'Nodes of different heights in lines of four: the odd nodes take all the space of their line and are as high as the tallest node.'>
	<tlFilter: #style>
	<tlFilter: #layout>
	| visualization |
	visualization := TLVisualization new.
	visualization styleSheet
		width: 50;
		height: [ :entity | 30 + (entity \\ 4 * 25) ];
		nodeLabel: #yourself;
		layout: ((TLLinearLayout perLine: 4)
				 gap: 15;
				 yourself).
	"The odd nodes take all the space of their line: they are as high as the tallest node of it"
	visualization styleSheet takeAllSpace: [ :entity | entity odd ].
	visualization addNodesFromEntities: (1 to: 12).
	^ visualization
]

{ #category : 'not working demos' }
TLDemos class >> exampleTreeExplorerCollectionHierarchy [
	"<script: 'self exampleTreeExplorerCollectionHierarchy open'>
	<tlFilter: #visuTemplate>
"
	| visualization |
	self flag: #clean.	"BROKEN FOR NOW. Because of triggers"
	visualization := TLTreeExplorer root: Collection expandProperty: #subclasses.

	visualization addInteraction: TLPopUpAction onMouseOver.
	^ visualization
]

{ #category : 'multi-visus-demos' }
TLDemos class >> exampleTwoConnectedVisualization [
	"Two visualizations: a click on a node of one colors the opposite node of the other one. The second one is opened in its own window and the first one is answered, so that it is opened like the other demos"

	<script: 'self exampleTwoConnectedVisualization open'>
	<tlDescription: 'Two visualizations which change each other: a click on a node colors the opposite node of the other one, in red from the first and in green from the second.'>
	<tlFilter: #interaction>
	| visu1 visu2 |
	self flag: #todo. "See how to add this visu in Cytoscape demos."
	visu1 := TLVisualization new.
	visu2 := TLVisualization new.
	visu1 styleSheet nodeLabel: #asString.
	visu2 styleSheet nodeLabel: #asString.
	visu1 addNodesFromEntities: (1 to: 5).
	visu2 addNodesFromEntities: (-5 to: -1).
	visu1 addInteraction: ((TLStyleCustomizationAction custom: [ :style | style backgroundColor: Color red ] target: [ :aNode | visu2 nodeForEntity: aNode entity negated ]) updateAlso: visu2) onClick.
	visu2 addInteraction: ((TLStyleCustomizationAction custom: [ :style | style backgroundColor: Color green ] target: [ :aNode | visu1 nodeForEntity: aNode entity negated ]) updateAlso: visu1) onClick.
	visu2 open.
	^ visu1
]

{ #category : 'demos' }
TLDemos class >> exampleVisualizationWithCompositeChildrenConnectionsShowing [
	<script: 'self exampleVisualizationWithCompositeChildrenConnectionsShowing open'>
	<tlDescription: 'Two composite nodes whose children are the prime factors of a number, with connections between the children, a legend, and interactions on mouse over and click.'>
	<tlFilter: #interaction>
	<tlFilter: #composite>
	<tlFilter: #legend>
	| visualization node1 node2 |
	visualization := TLVisualization new.
	visualization styleSheet
		nodeLabel: #value;
		childrenLayout: (TLLinearLayout gap: 20 ratio: 9 / 16).
	visualization layout gap: 30.
	visualization childrenProperty: #primeFactors.	"; showChildrenConnectionsOnParent"
	node1 := visualization addNodeFromEntity: (((1 to: 40) select: #isPrime) reduce: [ :a :b | a * b ]).
	node2 := visualization addNodeFromEntity: (((41 to: 100) select: #isPrime) reduce: [ :a :b | a * b ]).
	node1 styleSheet nodeLabelPosition: #left.
	node2 styleSheet nodeLabelPosition: #right.
	visualization allChildrenNodes do: [ :c | c styleSheet nodeLabelPosition: #inside ].
	node1 connectTo: node2.
	visualization allChildrenNodes
		connectFollowingProperty: [ :i | 
			i > 20
				ifTrue: [ i \\ 20 ]
				ifFalse: [ 0 ] ].
	visualization
		addInteraction: TLExpandCollapseCompositeNodeAction onCompositeNodeWithChildren onClick propagateToChildren;
		addInteraction: (TLStyleCustomizationAction custom: [ :d | d color: MDLColor red ] target: #incomingConnections) onMouseOver propagateToChildren;
		addInteraction: (TLStyleCustomizationAction custom: [ :d | d color: MDLColor blue ] target: #outgoingConnections) onMouseOver propagateToChildren.
	visualization legend
		description: 'Outgoing'
			forConnectionStyle:
			(TLStyleSheet new
				color: MDLColor blue;
				fontSize: '2em')
			icon: '→';
		description: 'Incoming'
			forConnectionStyle:
			(TLStyleSheet new
				color: MDLColor orange;
				fontSize: '2em')
			icon: '→'.
	^ visualization
]

{ #category : 'accessing' }
TLDemos class >> executeDemo: method [
	^ self perform: method 
]

{ #category : 'world menu' }
TLDemos class >> menuCommandOn: aBuilder [
	"Add a custom menu item to the world menu"

	<worldMenu>
	(aBuilder item: #'Open demo class')
		order: 1;
		iconName: #nautilus;
		parent: #Telescope;
		help: 'Browse the demo class of Telescope';
		action: [ self browse ]
]

{ #category : 'see class side' }
TLDemos >> seeClassSide [
]
