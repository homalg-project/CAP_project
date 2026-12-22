# SPDX-License-Identifier: GPL-2.0-or-later
# LinearClosuresForCAP: Linear closures
#
# Reading the implementation part of the package.
#

ReadPackage( "LinearClosuresForCAP", "gap/LinearClosure.gi" );

ReadPackage( "LinearClosuresForCAP", "gap/HomomorphismStructure.gi" );
  
#= comment for Julia (Groups are not available in Julia)
ReadPackage( "LinearClosuresForCAP", "gap/LinearClosureForGroupAsCategory.gi" );
# =#
