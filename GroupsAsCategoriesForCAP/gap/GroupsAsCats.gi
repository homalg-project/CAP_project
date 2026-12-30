# SPDX-License-Identifier: GPL-2.0-or-later
# GroupsAsCategoriesForCAP: Groups as categories on one object
#
# Implementations
#

####################################
##
## Constructors
##
####################################

## CompilerForCAP has issues with typing * when the input are group elements,
## so we hide * within this unresolvable function
InstallMethod( MultiplyGroupElements,
        [ IsMultiplicativeElementWithInverse, IsMultiplicativeElementWithInverse ],
        
  \* );

##
InstallMethod( GROUP_AS_CATEGORY,
        [ IsGroup ],
        
  FunctionWithNamedArguments(
  [
    [ "FinalizeCategory", true ],
  ],
  function( CAP_NAMED_ARGUMENTS, group )
    local group_name, group_as_category, is_finite;
    
    if HasName( group ) then
        group_name := Name( group );
    elif HasStructureDescription( group ) then
        group_name := StructureDescription( group );
    else
        group_name := String( group );
    fi;
    
    group_as_category :=
      CreateCapCategoryWithDataTypes(
              Concatenation( "GroupAsCategory( ", group_name," )" ),
              IsGroupAsCategory,
              IsObjectInGroupAsCategory,
              IsMorphismInGroupAsCategory,
              IsCapCategoryTwoCell,
              IsBool,
              CapJitDataTypeOfElementOfGroup( group ),
              fail
              : overhead := false );
    
    group_as_category!.compiler_hints :=
      rec( category_attribute_names := [
              "UnderlyingGroup",
              ],
           );
    
    SetUnderlyingGroup( group_as_category, group );
    
    SetIsCategoryWithDecidableLifts( group_as_category, true );
    
    SetIsCategoryWithDecidableColifts( group_as_category, true );
    
    SetIsObjectFiniteCategory( group_as_category, true );
    
    is_finite := HasIsFinite( group ) and IsFinite( group );
    
    if is_finite then
        
        SetIsFiniteCategory( group_as_category, true );
        
        SET_HOMOMORPHISM_STRUCTURE_ATTRIBUTES_FOR_GROUP_AS_CATEGORY( group_as_category );
            
    fi;
    
    INSTALL_FUNCTIONS_FOR_GROUP_AS_CATEGORY( group_as_category, is_finite );
    
    if CAP_NAMED_ARGUMENTS.FinalizeCategory then
        
        Finalize( group_as_category );
        
    fi;
    
    return group_as_category;
    
end ) );

##
InstallMethod( GroupAsCategory,
        [ IsGroup ],
        
  GROUP_AS_CATEGORY );

##
InstallMethodForCompilerForCAP( GroupAsCategoryUniqueObject,
        [ IsGroupAsCategory ],
        
  function( group_as_category )
    
    return ObjectConstructor( group_as_category, true );
    
end );

##
InstallMethodForCompilerForCAP( GroupAsCategoryMorphism,
        [ IsGroupAsCategory, IsMultiplicativeElementWithInverse ],
        
  function( group_as_category, group_element )
    local unique_object;
    
    unique_object := GroupAsCategoryUniqueObject( group_as_category );
    
    return MorphismConstructor( group_as_category,
                   unique_object,
                   group_element,
                   unique_object );
    
end );

####################################
##
## View
##
####################################

##
InstallMethod( ViewString,
        [ IsMorphismInGroupAsCategory ],
    
  function( alpha )
    
    return Concatenation( "<", ViewString( UnderlyingGroupElement( alpha ) ), ">" );
    
end );

##
InstallMethod( ViewString,
        [ IsObjectInGroupAsCategory ],
        
  function( obj )
    
    return "*";
    
end );

####################################
##
## Attributes
##
####################################

##
InstallMethod( ElementsOfUnderlyingGroup,
        [ IsGroupAsCategory ],
        
  function( group_as_category )
    
    return Elements( UnderlyingGroup( group_as_category ) );
    
end );

##
InstallMethod( PositionWithinElements,
        [ IsMorphismInGroupAsCategory ],
        
  function( alpha )
    
    return Position( ElementsOfUnderlyingGroup( CapCategory( alpha ) ), UnderlyingGroupElement( alpha ) );
    
end );

##
InstallMethod( DecomposeMorphismInGroupAsCategory,
        [ IsGroup, IsMultiplicativeElementWithInverse ],
        
  function( G, g )
    local expr, list, l, r, func;
    
    expr := Factorization( G, g );
    
    list := ExtRepOfObj( expr );
    
    l := Length( list );
    
    Assert( 0, IsEvenInt( l ) );
    
    l := l / 2;
    
    list := List( [ 1 .. l ], i -> list{[ 2 * i - 1 .. 2 * i ]} );
    
    r := Length( GeneratorsOfMagmaWithInverses( G ) );
    
    func :=
      function ( pair )
        if not IsPosInt( pair[2] ) then
            pair := [ pair[1] + r, -pair[2] ];
        fi;
        return ListWithIdenticalEntries( pair[2], -1 + pair[1] );
    end;
    
    return Concatenation( List( list, func ) );
    
end );

####################################
##
## Basic operations
##
####################################

InstallGlobalFunction( INSTALL_FUNCTIONS_FOR_GROUP_AS_CATEGORY,
  
  function( group_as_category, is_finite )
    local group;
    
    group := UnderlyingGroup( group_as_category );
    
    ##
    AddObjectConstructor( group_as_category,
      function( group_as_category, input )
        
        return CreateCapCategoryObjectWithAttributes( group_as_category );
        
    end );
    
    ##
    AddObjectDatum( group_as_category,
      function( group_as_category, object )
        
        return true;
        
    end );
    
    ##
    AddMorphismConstructor( group_as_category,
      function( group_as_category, source, group_element, target )

        return CreateCapCategoryMorphismWithAttributes( group_as_category,
                       source,
                       target,
                       UnderlyingGroupElement, group_element );
        
    end );
    
    ##
    AddMorphismDatum( group_as_category,
      function( group_as_category, morphism )
        
        return UnderlyingGroupElement( morphism );
        
    end );
    
    ##
    AddIsEqualForObjects( group_as_category,
      function( group_as_category, a, b )
        
        return true;
        
    end, 1 );
    
    ##
    AddIsEqualForMorphisms( group_as_category,
      function( group_as_category, alpha, beta )
        
        return UnderlyingGroupElement( alpha ) = UnderlyingGroupElement( beta );
        
    end );
    
    ##
    AddIsCongruentForMorphisms( group_as_category,
      function( group_as_category, alpha, beta )
        
        return IsEqualForMorphisms( group_as_category, alpha, beta );
        
    end );
    
    ##
    AddIsWellDefinedForObjects( group_as_category,
      function( group_as_category, x )
        
        return IsIdenticalObj( group_as_category, CapCategory( x ) );
        
    end );
    
    ##
    AddIsWellDefinedForMorphisms( group_as_category,
      function( group_as_category, alpha )
        
        return UnderlyingGroupElement( alpha ) in UnderlyingGroup( group_as_category );
        
    end );
    
    ##
    AddPreCompose( group_as_category,
      function( group_as_category, alpha, beta )
        
        return GroupAsCategoryMorphism( group_as_category,
                       MultiplyGroupElements( UnderlyingGroupElement( alpha ), UnderlyingGroupElement( beta ) ) );
        
    end );
    
    ##
    AddIdentityMorphism( group_as_category,
      function( group_as_category, unique_object )
        
        return GroupAsCategoryMorphism( group_as_category,
                       One( group ) );
        
    end );
    
    ##
    AddIsMonomorphism( group_as_category,
      function( group_as_category, mor )
        
        return true;
        
    end, 1 );
    
    ##
    AddIsEpimorphism( group_as_category,
      function( group_as_category, mor )
        
        return true;
        
    end, 1 );
    
    ##
    AddIsIsomorphism( group_as_category,
      function( group_as_category, mor )
        
        return true;
        
    end, 1 );
    
    ##
    AddInverseForMorphisms( group_as_category,
      function( group_as_category, alpha )
        
        return GroupAsCategoryMorphism( group_as_category,
                       InverseImmutable( UnderlyingGroupElement( alpha ) ) );
        
    end );
    
    ##
    AddIsLiftable( group_as_category,
      function( group_as_category, mor1, mor2 )
        
        return true;
        
    end, 1 );
    
    ##
    AddLift( group_as_category,
      function( group_as_category, alpha, beta )
        
        return PreCompose( group_as_category, alpha, InverseForMorphisms( group_as_category, beta ) );
        
    end );
    
    ##
    AddIsColiftable( group_as_category,
      function( group_as_category, mor1, mor2 )
        
        return true;
        
    end, 1 );
    
    ##
    AddColift( group_as_category,
      function( group_as_category, alpha, beta )
        
        return PreCompose( group_as_category, InverseForMorphisms( group_as_category, alpha ), beta );
        
    end );
    
    ##
    AddSetOfObjectsOfCategory( group_as_category,
      function( group_as_category )
        
        return [ GroupAsCategoryUniqueObject( group_as_category ) ];
        
    end );
    
    ##
    AddIsHomSetInhabited( group_as_category,
      function( group_as_category, source, range )
        
        return true;
        
    end );
    
    if is_finite then
        
        ##
        AddSetOfMorphismsOfFiniteCategory( group_as_category,
          function( group_as_category )
            
            return List( ElementsOfUnderlyingGroup( group_as_category ), el -> GroupAsCategoryMorphism( group_as_category, el ) );
            
        end );
        
        INSTALL_HOMOMORPHISM_STRUCTURE_FOR_GROUP_AS_CATEGORY( group_as_category );
        
    fi;
    
    if HasGeneratorsOfMagmaWithInverses( group ) then
        
        SetIsFinitelyGeneratedCategory( group_as_category, true );
        
        ##
        AddSetOfGeneratingMorphismsOfCategory( group_as_category,
          function( group_as_category )
            local gens;
            
            gens := GeneratorsOfMagmaWithInverses( UnderlyingGroup( group_as_category ) );
            
            gens := Concatenation( gens, List( gens, Inverse ) );
            
            return List( gens, el -> GroupAsCategoryMorphism( group_as_category, el ) );
            
        end );
        
        ##
        AddDecompositionOfMorphismInFinitelyGeneratedCategory( group_as_category,
          function( group_as_category, mor )
            
            return DecomposeMorphismInGroupAsCategory( UnderlyingGroup( group_as_category ), UnderlyingGroupElement( mor ) );
            
        end );

    fi;
    
end );

####################################
##
## Convenience
##
####################################

InstallOtherMethod( \*,
        [ IsMorphismInGroupAsCategory, IsMorphismInGroupAsCategory ],
        
        PreCompose );

InstallMethod( \=,
        [ IsMorphismInGroupAsCategory, IsMorphismInGroupAsCategory ],
        
        IsCongruentForMorphisms );

InstallOtherMethod( \/,
        [ IsMultiplicativeElementWithInverse, IsGroupAsCategory ],
        
  function( group_element, group_as_category )
    
    return GroupAsCategoryMorphism( group_as_category, group_element );
    
end );

##
InstallMethod( SetOfObjects,
        [ IsGroupAsCategory ],
        
  function( cat )
    
    return SetOfObjectsOfCategory( cat );
    
end );

##
InstallMethod( SetOfGeneratingMorphisms,
        [ IsGroupAsCategory ],
        
  function( cat )
    
    return SetOfGeneratingMorphismsOfCategory( cat );
    
end );

####################################
##
## Down
##
####################################

##
InstallMethod( Down,
        [ IsObjectInGroupAsCategory ],
        
  function( obj )
    
    return "*";
    
end );

##
InstallMethod( DownOnlyMorphismData,
        [ IsMorphismInGroupAsCategory ],
        
  function( mor )
    
    return UnderlyingGroupElement( mor );
    
end );
