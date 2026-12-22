#! @Chapter Examples and Tests

#! @Example
LoadPackage( "GroupsAsCategoriesForCAP", false );
#! true
S5 := SymmetricGroup( 5 );; SetName( S5, "S5" );;
CS5 := GroupAsCategory( S5 );;
HasIsObjectFiniteCategory( CS5 ) and IsObjectFiniteCategory( CS5 );
#! true
CanCompute( CS5, "RandomObjectByInteger" );
#! true
obj1 := RandomObjectByInteger( CS5, 1 );
#! *
IsHomSetInhabited( CS5, obj1, obj1 );
#! true
CanCompute( CS5, "RandomMorphismByInteger" );
#! true
RandomMorphismByInteger( CS5, 1 );;
RandomMorphismWithFixedSourceByInteger( CS5, obj1, 1 );;
RandomMorphismWithFixedRangeByInteger( CS5, obj1, 1 );;
RandomMorphismWithFixedSourceAndRangeByInteger( CS5, obj1, obj1, 1 );;
#! @EndExample
