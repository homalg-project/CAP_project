gap> START_TEST( "FiniteSkeletalDiscreteCategory" );

#
gap> LoadPackage( "FinSetsForCAP", false );
true
gap> D := FiniteSkeletalDiscreteCategory( 5 : range_cat := SkeletalFinSets );
FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] )
gap> Display( D );
A CAP category with name FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] ):

25 primitive operations were used to derive 69 operations for this category wh\
ich algorithmically
* IsCategoryWithDecidableColifts
* IsCategoryWithDecidableLifts
* IsFiniteCategory
* IsFinitelyPresentedCategory
* IsEquippedWithHomomorphismStructure
and furthermore mathematically
* IsDiscreteCategory
* IsSkeletalCategory
gap> zero := ObjectConstructor( D, 0 );
<An object in FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] )>
gap> IsWellDefinedForObjects( zero );
true
gap> ObjectDatum( zero ) = 0;
true
gap> Display( zero );
0
gap> IsEqualForObjects( zero, D[1] );
true
gap> id_zero := IdentityMorphism( D, zero );
<An identity morphism in FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] )>
gap> IsWellDefinedForMorphisms( id_zero );
true
gap> MorphismDatum( id_zero ) = fail;
true
gap> Display( id_zero );
0
|
| A morphism in FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] )
v
0
gap> mor := MorphismConstructor( zero, fail, zero );
<A morphism in FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] )>
gap> IsMonomorphism( mor );
true
gap> IsEpimorphism( mor );
true
gap> IsIsomorphism( mor );
true
gap> IsLiftable( mor, mor );
true
gap> Lift( mor, mor ) = mor;
true
gap> IsColiftable( mor, mor );
true
gap> Colift( mor, mor ) = mor;
true
gap> InverseForMorphisms( mor );
<An identity morphism in FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] )>
gap> IsOne( mor );
true
gap> mor = id_zero;
true
gap> IsEqualForMorphisms( PreCompose( id_zero, id_zero ), id_zero );
true
gap> objects := SetOfObjects( D );;
gap> Length( objects );
5
gap> ForAll( objects, o -> ForAll( MorphismsOfExternalHom( o, o ), IsOne ) );
true
gap> Length( SetOfMorphisms( D ) );
5
gap> Length( SetOfGeneratingMorphisms( D ) );
0
gap> DecompositionOfMorphismInFinitelyGeneratedCategory( id_zero ) = [  ];
true
gap> Length( SetOfDefiningRelations( D ) );
0
gap> STOP_TEST( "FiniteSkeletalDiscreteCategory" );
