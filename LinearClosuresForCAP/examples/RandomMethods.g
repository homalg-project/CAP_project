#! @Chapter Examples and Tests

#! @Section Random Methods for Linear Closure of Groups As Categories

#! @Example
LoadPackage( "GroupsAsCategoriesForCAP" );;
#! true
S5 := SymmetricGroup( 5 );; SetName( S5, "S5" );;
CS5 := GroupAsCategory( S5 );;
LoadPackage( "LinearClosuresForCAP", false );
#! true
compare_func := function( g, h ) return UnderlyingGroupElement( g ) < UnderlyingGroupElement( h ); end;;
ZZZ := HomalgRingOfIntegers();;
ZCG := LinearClosure( ZZZ, CS5, compare_func );;
CanCompute( ZCG, "RandomMorphismByInteger" );
#! true
obj1 := RandomObjectByInteger( ZCG, 1 );
#! LinearClosureObject(*)
RandomMorphismByInteger( ZCG, 1 );;
RandomMorphismWithFixedSourceByInteger( ZCG, obj1, 1 );;
RandomMorphismWithFixedRangeByInteger( ZCG, obj1, 1 );;
RandomMorphismWithFixedSourceAndRangeByInteger( ZCG, obj1, obj1, 1 );;
#! @EndExample
