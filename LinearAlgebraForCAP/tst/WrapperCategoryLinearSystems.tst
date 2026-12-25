# Test transport from the modeling category without fallback derivations.
gap> LoadPackage( "LinearAlgebraForCAP" );;
gap> C := MatrixCategory( HomalgFieldOfRationals() );;
gap> D := WrapperCategory( C, rec() : FinalizeCategory := false );;
gap> Finalize( D : disable_derivations := true );;
gap> i := AsMorphismInWrapperCategory( D, IdentityMorphism( 1 / C ) );;
gap> z := AsMorphismInWrapperCategory( D, ZeroMorphism( 1 / C, 1 / C ) );;
gap> s := SolveLinearSystemInAbCategory( D, [ [ i ] ], [ [ i ] ], [ i ] );;
gap> Length( s ) = 1 and IsIdenticalObj( CapCategory( s[1] ), D ) and IsOne( UnderlyingCell( s[1] ) );
true
gap> B := BasisOfSolutionsOfHomogeneousLinearSystemInLinearCategory( D, [ [ z ] ], [ [ i ] ] );;
gap> Length( B ) = 1 and Length( B[1] ) = 1 and IsIdenticalObj( CapCategory( B[1][1] ), D ) and not IsZero( UnderlyingCell( B[1][1] ) );
true
gap> wrappedSource := AsObjectInWrapperCategory( D, 1 / C );;
gap> wrappedRange := AsObjectInWrapperCategory( D, 2 / C );;
gap> wrappedHom := BasisOfExternalHom( D, wrappedSource, wrappedRange );;
gap> Length( wrappedHom ) = 2 and ForAll( wrappedHom, f -> IsIdenticalObj( Source( f ), wrappedSource ) and IsIdenticalObj( Range( f ), wrappedRange ) );
true
gap> List( wrappedHom, UnderlyingCell ) = BasisOfExternalHom( C, UnderlyingCell( wrappedSource ), UnderlyingCell( wrappedRange ) );
true
