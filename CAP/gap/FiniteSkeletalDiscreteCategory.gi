# SPDX-License-Identifier: GPL-2.0-or-later
# CAP: Categories, Algorithms, Programming
#
# Implementations
#

InstallTrueMethod( IsDiscreteCategory, IsTerminalCategory );

####################################
#
# Constructor
#
####################################

##
InstallGlobalFunction( FiniteSkeletalDiscreteCategory,
                       
  FunctionWithNamedArguments(
  [ 
    [ "range_cat", fail ],
    [ "FinalizeCategory", true ],
    ],
  function( CAP_NAMED_ARGUMENTS, list_of_gap_objects )
    local name, D;
    
    if IsInt( list_of_gap_objects ) then
        
        list_of_gap_objects := [ 0 .. list_of_gap_objects - 1 ];
        
    elif not IsList( list_of_gap_objects ) then
        
        Error( "the argument `list_of_gap_objects` must either be a list of GAP objects or an integer\n" );
        
    fi;
    
    name := Concatenation( "FiniteSkeletalDiscreteCategory( ", String( list_of_gap_objects ), " )" );
    
    D := CreateCapCategoryWithDataTypes( name,
                                         IsFiniteSkeletalDiscreteCategory,
                                         IsObjectInFiniteSkeletalDiscreteCategory,
                                         IsMorphismInFiniteSkeletalDiscreteCategory,
                                         IsCapCategoryTwoCell,
                                         rec( category := false,
                                              filter := IsObject ),
                                         fail,
                                         fail );
    
    D!.compiler_hints := rec( category_attribute_names := [ "UnderlyingListOfGapObjects" ] );
    
    SetUnderlyingListOfGapObjects( D, list_of_gap_objects );
    
    SetIsCategoryWithDecidableLifts( D, true );
    
    SetIsCategoryWithDecidableColifts( D, true );
    
    SetIsFiniteCategory( D, true );
    
    SetIsFinitelyPresentedCategory( D, true );
    
    SetIsSkeletalCategory( D, true );
    
    SetIsDiscreteCategory( D, true );
    
    ####################################
    #
    # Primitive operations
    #
    ####################################
    
    ##
    AddObjectConstructor( D,
      function( D, gap_object )
        
        #% CAP_JIT_DROP_NEXT_STATEMENT
        Assert( 0, gap_object in UnderlyingListOfGapObjects( D ) );
        
        return CreateCapCategoryObjectWithAttributes( D,
                                                      UnderlyingGapObject, gap_object );
        
    end );
    
    ##
    AddObjectDatum( D,
      function( D, object )
        
        return UnderlyingGapObject( object );
        
    end );
    
    ##
    AddMorphismConstructor( D,
      function( D, source, m, target )
        
        #% CAP_JIT_DROP_NEXT_STATEMENT
        Assert( 0, IsEqualForObjects( D, source, target ) );
        
        return CreateCapCategoryMorphismWithAttributes( D, source, target );
        
    end );
    
    ##
    AddMorphismDatum( D,
      function( D, morphism )
        
        return fail;
        
    end );
    
    ##
    AddIsWellDefinedForObjects( D,
      function( D, object )
        
        return UnderlyingGapObject( object ) in UnderlyingListOfGapObjects( D );
        
    end );
    
    ##
    AddIsWellDefinedForMorphisms( D,
      function( D, morphism )
        
        return IsEndomorphism( D, morphism ) and IsOne( D, morphism );
        
    end );
    
    AddIsEqualForObjects( D,
      function( D, object_1, object_2 )
        
        return UnderlyingGapObject( object_1 ) = UnderlyingGapObject( object_2 );
        
    end );
    
    ##
    AddIsHomSetInhabited( D,
      function( D, source, target )
          
          return IsEqualForObjects( D, source, target );
          
    end );
    
    ##
    AddIsEqualForMorphisms( D,
      function( D, morphism_1, morphism_2 )
        
        return true;
        
    end, 1 );
    
    ##
    AddIdentityMorphism( D,
      function( D, object )
        
        return MorphismConstructor( D, object, fail, object );
        
    end );
    
    ##
    AddPreCompose( D,
      function( D, morphism_1, morphism_2 )
        
        return morphism_1;
        
    end );
    
    ##
    AddIsMonomorphism( D,
      function( D, mor )
        
        return true;
        
    end, 1 );
    
    ##
    AddIsEpimorphism( D,
      function( D, mor )
        
        return true;
        
    end, 1 );
    
    ##
    AddIsIsomorphism( D,
      function( D, mor )
        
        return true;
        
    end, 1 );
    
    ##
    AddInverseForMorphisms( D,
      function( D, alpha )
        
        return IdentityMorphism( D, Source( alpha ) );
        
    end );
    
    ##
    AddIsLiftable( D,
      function( D, mor1, mor2 )
        
        return true;
        
    end, 1 );
    
    ##
    AddLift( D,
      function( D, alpha, beta )
        
        return IdentityMorphism( D, Source( alpha ) );
        
    end );
    
    ##
    AddIsColiftable( D,
      function( D, mor1, mor2 )
        
        return true;
        
    end, 1 );
    
    ##
    AddColift( D,
      function( D, alpha, beta )
        
        return IdentityMorphism( D, Range( alpha ) );
        
    end );
    
    ##
    AddSetOfObjectsOfCategory( D,
      function( D )
        
        return List( UnderlyingListOfGapObjects( D ), obj -> ObjectConstructor( D, obj ) );
        
    end );
    
    ##
    AddSetOfMorphismsOfFiniteCategory( D,
      function( D )
        
        return List( SetOfObjectsOfCategory( D ), obj -> IdentityMorphism( D, obj ) );
        
    end );
    
    ##
    AddSetOfGeneratingMorphismsOfCategory( D,
      function( D )
        
        return CapJitTypedExpression( [ ], {} -> CAP_INTERNAL_GET_DATA_TYPE_FROM_STRING( "list_of_morphisms", D ) );
        
    end, 1 );
    
    ## all morphisms are identity morphisms, which are represented by the empty word
    AddDecompositionOfMorphismInFinitelyGeneratedCategory( D,
      function( D, morphism )
        
        return CapJitTypedExpression( [ ], {} -> CAP_INTERNAL_GET_DATA_TYPE_FROM_STRING( "list_of_integers", D ) );
        
    end, 1 );
    
    ##
    AddSetOfDefiningRelationsOfCategory( D,
      function( D )
        
        return CapJitTypedExpression( [ ], {} -> CAP_INTERNAL_GET_DATA_TYPE_FROM_STRING( "list_for_defining_relations", D ) );
        
    end, 1 );
    
    if IsCapCategory( CAP_NAMED_ARGUMENTS.range_cat ) then
        
        SET_RANGE_CATEGORY_Of_HOMOMORPHISM_STRUCTURE( D, CAP_NAMED_ARGUMENTS.range_cat );
        
    fi;
    
    ##
    AddMorphismsOfExternalHom( D,
      function( D, source, target )
        local endo;
        
        ## a trick to avoid an if/else statement (see ?CompilerForCAP:Requirements):
        endo := IsEqualForObjects( D, source, target );
        
        return [ IdentityMorphism( D, source ) ]{Filtered( [ 1 ], i -> endo )};
        
    end );
    
    if CAP_NAMED_ARGUMENTS.FinalizeCategory then
        
        Finalize( D );
        
    fi;
    
    return D;
    
end ) );

##
InstallMethodForCompilerForCAP( SetOfObjects,
        "for a finite skeletal discrete category",
        [ IsFiniteSkeletalDiscreteCategory ],
        
  function( D )
    
    return SetOfObjectsOfCategory( D );
    
end );

##
InstallMethodForCompilerForCAP( SetOfGeneratingMorphisms,
        "for a finite skeletal discrete category",
        [ IsFiniteSkeletalDiscreteCategory ],
        
  function( D )
    
    return SetOfGeneratingMorphismsOfCategory( D );
    
end );

##
InstallMethodForCompilerForCAP( SetOfDefiningRelations,
        "for a finite skeletal discrete category",
        [ IsFiniteSkeletalDiscreteCategory ],
        
  function( D )
    
    return SetOfDefiningRelationsOfCategory( D );
    
end );

#################################
#
# Operators
#
#################################

##
InstallOtherMethod( \[\],
               "for a finite skeletal discrete category and a positive integer",
               [ IsFiniteSkeletalDiscreteCategory, IsInt ],
               
  function ( D, index )
    local objects;

    objects := SetOfObjectsOfCategory( D );
    
    if index <= 0 or index > Length( objects ) then
        
        # COVERAGE_IGNORE_NEXT_LINE
        Error( "out of bounds access\n" );
        
    fi;
    
    return objects[index];
    
end );

#################################
#
# View & Display
#
#################################

##
InstallMethod( DisplayString,
        [ IsObjectInFiniteSkeletalDiscreteCategory ],

  function( object )
    
    return Concatenation( String( UnderlyingGapObject( object ) ), "\n" );
    
end );

##
InstallMethod( DisplayString,
        [ IsMorphismInFiniteSkeletalDiscreteCategory ],

  function( morphism )
    
    return Concatenation( DisplayString( Source( morphism ) ),
                          "|\n| ",
                          String( morphism ),
                          "\nv\n",
                          DisplayString( Target( morphism ) ) );
    
end );

