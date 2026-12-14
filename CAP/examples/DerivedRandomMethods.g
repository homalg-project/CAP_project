#! @Chapter Examples and Tests

#! @Section Derived Random Methods

#! @Subsection Derived Random Methods in GroupsAsCategoriesForCAP

#! @Example

LoadPackage( "CAP", false );
#! true
LoadPackage( "MonoidalCategories", false );
#! true
T := TerminalCategoryWithSingleObject( );
#! TerminalCategoryWithSingleObject( )
IsFiniteCategory( T );
#! true
obj0 := RandomObjectByInteger( T, 1 );
#! <A zero object in TerminalCategoryWithSingleObject( )>
IsEmpty( MissingOperationsForConstructivenessOfCategory( T, "IsEquippedWithHomomorphismStructure" ) );
#! true
RandomMorphismWithFixedSourceByInteger( T, obj0, 1 );
#! <A zero, identity morphism in TerminalCategoryWithSingleObject( )>
RandomMorphismWithFixedRangeByInteger( T, obj0, 1 );
#! <A zero, identity morphism in TerminalCategoryWithSingleObject( )>
RandomMorphismWithFixedSourceAndRangeByInteger( T, obj0, obj0, 1 );
#! <A zero, identity morphism in TerminalCategoryWithSingleObject( )>
T := TerminalCategoryWithMultipleObjects( );
#! TerminalCategoryWithMultipleObjects( )
CanCompute( T, "RandomObjectByInteger" );
#! false
CanCompute( T, "RandomMorphismByInteger" );
#! false
CanCompute( T, "RandomMorphismWithFixedSourceAndRangeByInteger" );
#! true
obj1 := InitialObject(T);
#! <A zero object in TerminalCategoryWithMultipleObjects( )>
obj2 := TerminalObject(T);
#! <A zero object in TerminalCategoryWithMultipleObjects( )>
IsEqualForObjects( obj1, obj2 );
#! false
RandomMorphismWithFixedSourceAndRangeByInteger(T, obj1, obj2, 1);
#! <A zero, isomorphism in TerminalCategoryWithMultipleObjects( )>
D := FiniteSkeletalDiscreteCategory( [ 1 .. 10 ] );
#! FiniteSkeletalDiscreteCategory( [ 1 .. 10 ] )
IsFiniteCategory( D );
#! true
obj3 := RandomObjectByInteger( D, 1 );
#! <An object in FiniteSkeletalDiscreteCategory( [ 1 .. 10 ] )>
HasIsEquippedWithHomomorphismStructure( D ) and IsEquippedWithHomomorphismStructure( D );
#! false
IsLocallyFiniteCategory( T );
#! true
mor1 := RandomMorphismByInteger( D, 1 );
#! <An identity morphism in FiniteSkeletalDiscreteCategory( [ 1 .. 10 ] )>
mor2 := RandomMorphismWithFixedRangeByInteger( D, obj3, 1 );
#! <An identity morphism in FiniteSkeletalDiscreteCategory( [ 1 .. 10 ] )>
mor3 := RandomMorphismWithFixedSourceByInteger( D, obj3, 1 );
#! <An identity morphism in FiniteSkeletalDiscreteCategory( [ 1 .. 10 ] )>
# @drop_example_in_Julia
#! @EndExample
