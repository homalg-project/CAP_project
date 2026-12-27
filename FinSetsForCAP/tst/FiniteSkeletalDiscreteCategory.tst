gap> START_TEST( "FiniteSkeletalDiscreteCategory" );

#
gap> LoadPackage( "FinSetsForCAP", false );
true
gap> D := FiniteSkeletalDiscreteCategory( 5 : range_cat := SkeletalFinSets );
FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] )
gap> Display( D );
A CAP category with name FiniteSkeletalDiscreteCategory( [ 0 .. 4 ] ):

16 primitive operations were used to derive 67 operations for this category wh\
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
