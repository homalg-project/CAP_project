#! @Chapter Examples and Tests

#! @Example
LoadPackage( "GroupsAsCategoriesForCAP", false );
#! true
G := SymmetricGroup( 3 );;
StructureDescription( G );
#! "S3"
CG := GroupAsCategory( G );
#! GroupAsCategory( S3 )
Display( CG );
#! A CAP category with name GroupAsCategory( S3 ):
#! 
#! 29 primitive operations were used to derive 66 operations for this category \
#! which algorithmically
#! * IsCategoryWithDecidableColifts
#! * IsCategoryWithDecidableLifts
#! * IsFiniteCategory
#! * IsFinitelyGeneratedCategory
#! * IsEquippedWithHomomorphismStructure
u := GroupAsCategoryUniqueObject( CG );;
SetOfObjects( CG ) = [ u ];
#! true
SetOfGeneratingMorphisms( CG );
#! [ <(1,2,3)>, <(1,2)>, <(1,3,2)>, <(1,2)> ]
Length( SetOfMorphismsOfFiniteCategory( CG ) ) = Size( G );
#! true
x := (2,3) / CG;;
id := () / CG;;
x * x = id;
#! true
IsIdenticalObj( x * x, id );
#! false
alpha := GroupAsCategoryMorphism( CG, (1,2,3) );
#! <(1,2,3)>
alpha * Inverse( alpha ) = IdentityMorphism( u );
#! true
DecompositionOfMorphismInFinitelyGeneratedCategory( Inverse( alpha ) );
#! [ 2 ]
beta := GroupAsCategoryMorphism( CG, (1,2,3,5) );
#! <(1,2,3,5)>
IsWellDefined( beta );
#! false
gamma := GroupAsCategoryMorphism( CG, (1,3) );
#! <(1,3)>
IsWellDefined( gamma );
#! true
DecompositionOfMorphismInFinitelyGeneratedCategory( gamma );
#! [ 1, 0 ]
IsLiftable( alpha, gamma );
#! true
Lift( alpha, gamma ) * gamma = alpha;
#! true
IsColiftable( alpha, gamma );
#! true
alpha * Colift( alpha, gamma ) = gamma;
#! true
Length( HomomorphismStructureOnObjects( u, u ) ) = Size( G );
#! true
InterpretMorphismFromDistinguishedObjectToHomomorphismStructureAsMorphism(
        u,u,
        PreCompose(
                InterpretMorphismAsMorphismFromDistinguishedObjectToHomomorphismStructure( alpha ),
                HomomorphismStructureOnMorphisms( gamma, Inverse( gamma ) ) ) )
= gamma * alpha * Inverse( gamma );
#! true
#! @EndExample
