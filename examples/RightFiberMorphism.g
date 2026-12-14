#! @Chunk RightFiberMorphism

#! @Example
LoadPackage( "FinSetsForCAP", false );
#! true
a := FinSet( 3 );
#! |3|
b := FinSet( 2 );
#! |2|
right := RightFiberMorphism( a, b );
#! |128| → |8|
#! @EndExample
