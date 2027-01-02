gap> START_TEST( "boolean_operations_in_ProductCategory" );

#
gap> LoadPackage( "CAP", false );
true

#
gap> C := FiniteSkeletalDiscreteCategory( [ "a" ] );;
gap> D := FiniteSkeletalDiscreteCategory( [ "b" ] );;
gap> a := "a" / C;;
gap> b := "b" / D;;
gap> P := ProductCategory( [ C, D ] );;
gap> IsWellDefinedForObjects( ProductCategoryObject( P, [ a, b ] ) );
true
gap> IsWellDefinedForObjects( ProductCategoryObject( P, [ b, a ] ) );
false
gap> IsWellDefinedForObjects( ProductCategoryObject( P, [ a ] ) );
false

#
gap> STOP_TEST( "boolean_operations_in_ProductCategory" );

