# Test transport from the modeling category without fallback derivations.
gap> LoadPackage( "CAP" );;
gap> C := FiniteSkeletalDiscreteCategory( [ 1, 2 ] );;
gap> D := WrapperCategory( C, rec() : FinalizeCategory := false );;
gap> Finalize( D : disable_derivations := true );;
gap> L := SetOfMorphismsOfFiniteCategory( D );;
gap> Length( L ) = 2 and ForAll( L, f -> IsIdenticalObj( CapCategory( f ), D ) and IsOne( UnderlyingCell( f ) ) );
true
gap> wrappedSource := SetOfObjectsOfCategory( D )[1];;
gap> wrappedHom := MorphismsOfExternalHom( D, wrappedSource, wrappedSource );;
gap> Length( wrappedHom ) = 1 and IsIdenticalObj( Source( wrappedHom[1] ), wrappedSource ) and IsIdenticalObj( Range( wrappedHom[1] ), wrappedSource );
true
gap> IsEmpty( MorphismsOfExternalHom( D, wrappedSource, SetOfObjectsOfCategory( D )[2] ) );
true
