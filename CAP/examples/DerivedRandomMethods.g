#! @Chapter Examples and Tests

#! @Section Derived Random Methods

#! @Subsection Derived Random Methods in GroupsAsCategoriesForCAP

#! @Example

LoadPackage( "CAP", false );
#! true
LoadPackage( "GroupsAsCategoriesForCAP", false );
#! true
S5 := SymmetricGroup( 5 );; SetName( S5, "S5" );;
CS5 := GroupAsCategory( S5 );;
IsCapCategory( CS5 );
#! true
HasIsObjectFiniteCategory( CS5 ) and IsObjectFiniteCategory( CS5 );
#! true
CanCompute( CS5, "RandomObjectByInteger" );
#! true
CanCompute( CS5, "RandomMorphismByInteger" );
#! true
obj1 := RandomObjectByInteger( CS5, 1 );
#! *
RandomMorphismByInteger( CS5, 1 );;
RandomMorphismWithFixedSourceByInteger( CS5, obj1, 1 );;
LoadPackage( "LinearClosuresForCAP", false );
#! true
compare_func := function( g, h ) return UnderlyingGroupElement( g ) < UnderlyingGroupElement( h ); end;;
ZZZ := HomalgRingOfIntegers();;
ZCG := LinearClosure( ZZZ, CS5, compare_func );;
CanCompute( ZCG, "RandomMorphismByInteger" );
#! true
obj2 := RandomObjectByInteger( ZCG, 1 );
#! LinearClosureObject(*)
RandomMorphismByInteger( ZCG, 1 );;
RandomMorphismWithFixedRangeByInteger( ZCG, obj2, 1 );;
RandomMorphismWithFixedSourceAndRangeByInteger( ZCG, obj2, obj2, 1 );;
#! @EndExample
