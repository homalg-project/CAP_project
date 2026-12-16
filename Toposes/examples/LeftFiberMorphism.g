#! @Chunk LeftFiberMorphism

#! @Example
LoadPackage( "FinSetsForCAP", false );
#! true
a := FinSet( 2 );
#! |2|
b := FinSet( 3 );
#! |3|
left := LeftFiberMorphism( a, b );
#! |128| → |8|
#! @EndExample
