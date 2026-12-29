#! @Chapter Examples and Tests

#! @Section Finite skeletal discrete categories

#! @Example
LoadPackage( "CAP", false );
#! true
D := FiniteSkeletalDiscreteCategory( [ 1 .. 5 ] );
#! FiniteSkeletalDiscreteCategory( [ 1 .. 5 ] )
Display( D );
#! A CAP category with name FiniteSkeletalDiscreteCategory( [ 1 .. 5 ] ):
#! 
#! 25 primitive operations were used to derive 62 operations for this category \
#! which algorithmically
#! * IsCategoryWithDecidableColifts
#! * IsCategoryWithDecidableLifts
#! * IsFiniteCategory
#! * IsFinitelyPresentedCategory
#! and furthermore mathematically
#! * IsDiscreteCategory
#! * IsSkeletalCategory
one := ObjectConstructor( D, 1 );
#! <An object in FiniteSkeletalDiscreteCategory( [ 1 .. 5 ] )>
IsWellDefinedForObjects( one );
#! true
ObjectDatum( one ) = 1;
#! true
Display( one );
#! 1
IsEqualForObjects( one, D[1] );
#! true
IsHomSetInhabited( one, one );
#! true
id_one := IdentityMorphism( D, one );
#! <An identity morphism in FiniteSkeletalDiscreteCategory( [ 1 .. 5 ] )>
IsWellDefinedForMorphisms( id_one );
#! true
MorphismDatum( id_one ) = fail;
#! true
Display( id_one );
#! 1
#! |
#! | A morphism in FiniteSkeletalDiscreteCategory( [ 1 .. 5 ] )
#! v
#! 1
IsEqualForMorphisms( PreCompose( id_one, id_one ), id_one );
#! true
objects := SetOfObjects( D );;
Length( objects );
#! 5
ForAll( objects, o -> ForAll( MorphismsOfExternalHom( o, o ), IsOne ) );
#! true
Length( SetOfMorphisms( D ) );
#! 5
Length( SetOfGeneratingMorphisms( D ) );
#! 0
DecompositionOfMorphismInFinitelyGeneratedCategory( id_one ) = [  ];
#! true
Length( SetOfDefiningRelations( D ) );
#! 0
#! @EndExample
