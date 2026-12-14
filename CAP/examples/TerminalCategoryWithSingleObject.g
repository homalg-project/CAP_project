#! @Chapter Examples and Tests

#! @Section Terminal category

#! @Example
LoadPackage( "CAP", false );
#! true
T := TerminalCategoryWithSingleObject( );
#! TerminalCategoryWithSingleObject( )
i := InitialObject( T );
#! <A zero object in TerminalCategoryWithSingleObject( )>
t := TerminalObject( T );
#! <A zero object in TerminalCategoryWithSingleObject( )>
z := ZeroObject( T );
#! <A zero object in TerminalCategoryWithSingleObject( )>
Display( i );
#! A zero object in TerminalCategoryWithSingleObject( ).
Display( t );
#! A zero object in TerminalCategoryWithSingleObject( ).
Display( z );
#! A zero object in TerminalCategoryWithSingleObject( ).
IsIdenticalObj( i, z );
#! false
IsIdenticalObj( t, z );
#! false
IsWellDefined( z );
#! true
id_z := IdentityMorphism( z );
#! <A zero, identity morphism in TerminalCategoryWithSingleObject( )>
fn_z := ZeroObjectFunctorial( T );
#! <A zero, identity morphism in TerminalCategoryWithSingleObject( )>
IsWellDefined( fn_z );
#! true
IsEqualForMorphisms( id_z, fn_z );
#! true
IsCongruentForMorphisms( id_z, fn_z );
#! true
Length( SetOfObjects( T ) );
#! 1
Length( SetOfMorphisms( T ) );
#! 1
Length( SetOfGeneratingMorphisms( T ) );
#! 0
DecompositionOfMorphismInFinitelyGeneratedCategory( id_z ) = [  ];
#! true
DecompositionOfMorphismInFinitelyGeneratedLinearCategory( id_z ) = [[], []];
#! true
Length( SetOfDefiningRelations( T ) );
#! 0
Length( SetOfDefiningLinearRelations( T ) );
#! 0
Length( BasisOfExternalHom( z, z ) );
#! 0
Length( CoefficientsOfMorphism( id_z ) );
#! 0
IsLiftable( id_z, fn_z );
#! true
Lift( id_z, fn_z );
#! <A zero, identity morphism in TerminalCategoryWithSingleObject( )>
IsColiftable( id_z, fn_z );
#! true
Colift( id_z, fn_z );
#! <A zero, identity morphism in TerminalCategoryWithSingleObject( )>
DirectProduct( T, [ ] );
#! <A zero object in TerminalCategoryWithSingleObject( )>
Equalizer( T, z, [ ] );
#! <A zero object in TerminalCategoryWithSingleObject( )>
Coproduct( T, [ ] );
#! <A zero object in TerminalCategoryWithSingleObject( )>
Coequalizer( T, z, [ ] );
#! <A zero object in TerminalCategoryWithSingleObject( )>
Top := Opposite( T );
#! Opposite( TerminalCategoryWithSingleObject( ) )
zop := TerminalObject( Top );
#! <A zero object in Opposite( TerminalCategoryWithSingleObject( ) )>
id_zop := IdentityMorphism( zop );
#! <A zero, identity morphism in Opposite( TerminalCategoryWithSingleObject( ) )>
Length( SetOfObjects( Top ) );
#! 1
Length( SetOfMorphisms( Top ) );
#! 1
Length( SetOfGeneratingMorphisms( Top ) );
#! 0
DecompositionOfMorphismInFinitelyGeneratedCategory( id_zop ) = [  ];
#! true
DecompositionOfMorphismInFinitelyGeneratedLinearCategory( id_zop ) = [[], []];
#! true
Length( SetOfDefiningRelations( Top ) );
#! 0
Length( SetOfDefiningLinearRelations( Top ) );
#! 0
Length( BasisOfExternalHom( zop, zop ) );
#! 0
Length( CoefficientsOfMorphism( id_zop ) );
#! 0
W := WrapperCategory( T, rec( ) );
#! WrapperCategory( TerminalCategoryWithSingleObject( ) )
zw := TerminalObject( W );
#! <An object in WrapperCategory( TerminalCategoryWithSingleObject( ) )>
id_zw := IdentityMorphism( zw );
#! <An identity morphism in WrapperCategory( TerminalCategoryWithSingleObject( ) )>
Length( SetOfObjects( W ) );
#! 1
Length( SetOfMorphisms( W ) );
#! 1
Length( SetOfGeneratingMorphisms( W ) );
#! 0
DecompositionOfMorphismInFinitelyGeneratedCategory( id_zw ) = [  ];
#! true
DecompositionOfMorphismInFinitelyGeneratedLinearCategory( id_zw ) = [[], []];
#! true
Length( SetOfDefiningRelations( W ) );
#! 0
Length( SetOfDefiningLinearRelations( W ) );
#! 0
Length( BasisOfExternalHom( zw, zw ) );
#! 0
Length( CoefficientsOfMorphism( id_zw ) );
#! 0
#! @EndExample
