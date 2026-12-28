gap> START_TEST( "GroupsAsCats" );

#
gap> LoadPackage( "GroupsAsCategoriesForCAP", false );
true
gap> G := SymmetricGroup( 3 );;
gap> CG := GroupAsCategory( G );;
gap> u := GroupAsCategoryUniqueObject( CG );;
gap> ObjectDatum( u );
true
gap> SetOfObjects( CG ) = [ u ];
true
gap> gens := SetOfGeneratingMorphisms( CG );
[ <(1,2,3)>, <(1,2)>, <(1,3,2)>, <(1,2)> ]
gap> mor := gens[1];
<(1,2,3)>
gap> MorphismDatum( mor );
(1,2,3)
gap> IsMonomorphism( mor );
true
gap> IsEpimorphism( mor );
true
gap> IsIsomorphism( mor );
true
gap> mors := SetOfMorphisms( CG );
[ <()>, <(2,3)>, <(1,2)>, <(1,2,3)>, <(1,3,2)>, <(1,3)> ]
gap> decs := List( mors, DecompositionOfMorphismInFinitelyGeneratedCategory );
[ [  ], [ 0, 1 ], [ 1 ], [ 0 ], [ 2 ], [ 1, 0 ] ]
gap> List( decs, dec -> PreComposeList( u, gens{1 + dec}, u ) ) = mors;
true

#
gap> STOP_TEST( "GroupsAsCats" );

