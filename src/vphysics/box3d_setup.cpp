#include "box3d_setup.h"

#include "conversion.h"

#include "tier0/dbg.h"
#include "tier0/memalloc.h"
#include "tier0/platform.h"

#include "box3d/base.h"
#include "box3d/box3d.h"
#include "box3d/constants.h"

static void *Box3DAlloc( size_t nSize, int32_t nAlignment )
{
	return MemAlloc_AllocAligned( nSize, nAlignment );
}

static void Box3DFree( void *pMemory, size_t )
{
	MemAlloc_FreeAligned( pMemory );
}

static void Box3DLog( const char *pMessage )
{
	DevMsg( 2, "Box3D: %s\n", pMessage );
}

static int Box3DAssert( const char *pCondition, const char *pFileName, int nLineNumber )
{
	Warning( "BOX3D ASSERTION: %s, %s, line %d\n", pCondition, pFileName, nLineNumber );
	return Plat_IsInDebugSession() ? 1 : 0;
}

void SetupBox3D()
{
	b3SetAllocator( Box3DAlloc, Box3DFree );
	b3SetLengthUnitsPerMeter( IVP_TO_SOURCE );
	b3SetLogFcn( Box3DLog );
	b3SetAssertFcn( Box3DAssert );
}

bool RunBox3DSelfTest()
{
	const b3WorldDef worldDef = b3DefaultWorldDef();
	const b3WorldId world = b3CreateWorld( &worldDef );
	if ( B3_IS_NULL( world ) )
	{
		Warning( "VPhysics critical check failed: Box3D could not create a physics world\n" );
		return false;
	}

	if ( !b3World_IsValid( world ) )
	{
		Warning( "VPhysics critical check failed: Box3D created an invalid physics world\n" );
		return false;
	}

	b3World_Step( world, 1.0f / 60.0f, 1 );
	const bool isValidAfterStep = b3World_IsValid( world );
	if ( isValidAfterStep )
		b3DestroyWorld( world );

	if ( !isValidAfterStep )
	{
		Warning( "VPhysics critical check failed: Box3D physics world became invalid after a simulation step\n" );
		return false;
	}

	Msg( "VPhysics critical check passed: Box3D world creation and simulation step\n" );
	return true;
}
