#include "tier0/dbg.h"
#include "tier0/memalloc.h"
#include "tier0/minidump.h"
#include "tier0/platform.h"

#include <cstdarg>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <vector>

namespace {
thread_local SpewType_t s_SpewType = SPEW_MESSAGE;
SpewOutputFunc_t s_SpewOutputFunc = nullptr;
AssertFailedNotifyFunc_t s_AssertFailedNotifyFunc = nullptr;

void SpewV( SpewType_t type, const tchar *pFormat, va_list args )
{
	if ( pFormat == nullptr )
	{
		return;
	}

	va_list copy;
	va_copy( copy, args );
	const int length = std::vsnprintf( nullptr, 0, pFormat, copy );
	va_end( copy );
	if ( length < 0 )
	{
		std::fprintf( stderr, "VPhysics: failed to format console message\n" );
		return;
	}

	std::vector<tchar> buffer( static_cast<size_t>( length ) + 1 );
	std::vsnprintf( buffer.data(), buffer.size(), pFormat, args );

	if ( s_SpewOutputFunc != nullptr )
	{
		s_SpewOutputFunc( type, buffer.data() );
	}
	else
	{
		DefaultSpewFunc( type, buffer.data() );
	}
}
}

void _SpewInfo( SpewType_t type, const tchar *, int )
{
	s_SpewType = type;
}

SpewRetval_t _SpewMessage( const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( s_SpewType, pFormat, args );
	va_end( args );
	return s_SpewType == SPEW_ASSERT ? SPEW_DEBUGGER : SPEW_CONTINUE;
}

void _ExitOnFatalAssert( const tchar *, int )
{
	std::abort();
}

bool ShouldUseNewAssertDialog()
{
	return false;
}

bool DoNewAssertDialog( const tchar *, int, const tchar * )
{
	return false;
}

bool SetupWin32ConsoleIO()
{
	return true;
}

bool HushAsserts()
{
	return false;
}

void SetAssertFailedNotifyFunc( AssertFailedNotifyFunc_t func )
{
	s_AssertFailedNotifyFunc = func;
}

void CallAssertFailedNotifyFunc( const char *pFile, int nLine, const char *pMessage )
{
	if ( s_AssertFailedNotifyFunc != nullptr )
	{
		s_AssertFailedNotifyFunc( pFile, nLine, pMessage );
	}
}

void _AssertValidReadPtr( void *, int )
{
}

void _AssertValidWritePtr( void *, int )
{
}

void AssertValidStringPtr( const tchar *, int )
{
}

void SpewOutputFunc( SpewOutputFunc_t func )
{
	s_SpewOutputFunc = func;
}

SpewOutputFunc_t GetSpewOutputFunc()
{
	return s_SpewOutputFunc;
}

SpewRetval_t DefaultSpewFunc( SpewType_t type, const tchar *pMessage )
{
	if ( pMessage == nullptr )
	{
		return SPEW_CONTINUE;
	}

	FILE *output = ( type == SPEW_WARNING || type == SPEW_ASSERT || type == SPEW_ERROR ) ? stderr : stdout;
	std::fprintf( output, "%s", pMessage );
	std::fflush( output );
	return type == SPEW_ASSERT ? SPEW_DEBUGGER : SPEW_CONTINUE;
}

SpewRetval_t DefaultSpewFuncAbortOnAsserts( SpewType_t type, const tchar *pMessage )
{
	const SpewRetval_t retval = DefaultSpewFunc( type, pMessage );
	return type == SPEW_ASSERT ? SPEW_ABORT : retval;
}

const tchar *GetSpewOutputGroup()
{
	return "";
}

int GetSpewOutputLevel()
{
	return 1;
}

const Color *GetSpewOutputColor()
{
	return nullptr;
}

void SpewActivate( const tchar *, int )
{
}

bool IsSpewActive( const tchar *, int )
{
	return true;
}

void Msg( const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_MESSAGE, pFormat, args );
	va_end( args );
}

void MsgV( const tchar *pFormat, va_list args )
{
	SpewV( SPEW_MESSAGE, pFormat, args );
}

void DMsg( const tchar *, int, const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_MESSAGE, pFormat, args );
	va_end( args );
}

void Warning( const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_WARNING, pFormat, args );
	va_end( args );
}

void WarningV( const tchar *pFormat, va_list args )
{
	SpewV( SPEW_WARNING, pFormat, args );
}

void DWarning( const tchar *, int, const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_WARNING, pFormat, args );
	va_end( args );
}

void Log( const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_LOG, pFormat, args );
	va_end( args );
}

void LogV( const tchar *pFormat, va_list args )
{
	SpewV( SPEW_LOG, pFormat, args );
}

void DLog( const tchar *, int, const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_LOG, pFormat, args );
	va_end( args );
}

void Error( const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_ERROR, pFormat, args );
	va_end( args );
	std::abort();
}

void ErrorV( const tchar *pFormat, va_list args )
{
	SpewV( SPEW_ERROR, pFormat, args );
	std::abort();
}

void DevMsg( int, const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_MESSAGE, pFormat, args );
	va_end( args );
}

void DevMsg( const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_MESSAGE, pFormat, args );
	va_end( args );
}

void DevWarning( int, const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_WARNING, pFormat, args );
	va_end( args );
}

void DevWarning( const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_WARNING, pFormat, args );
	va_end( args );
}

void ConMsg( int, const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_MESSAGE, pFormat, args );
	va_end( args );
}

void ConMsg( const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_MESSAGE, pFormat, args );
	va_end( args );
}

void ConColorMsg( int, const Color &, const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_MESSAGE, pFormat, args );
	va_end( args );
}

void ConColorMsg( const Color &, const tchar *pFormat, ... )
{
	va_list args;
	va_start( args, pFormat );
	SpewV( SPEW_MESSAGE, pFormat, args );
	va_end( args );
}

const CPUInformation *GetCPUInformation()
{
	return nullptr;
}

struct tm *Plat_localtime( const time_t *pTime, struct tm *pResult )
{
	if ( pTime == nullptr || pResult == nullptr )
	{
		return nullptr;
	}
#ifdef _WIN32
	return localtime_s( pResult, pTime ) == 0 ? pResult : nullptr;
#else
	return localtime_r( pTime, pResult );
#endif
}

bool Plat_IsInDebugSession( bool )
{
	return false;
}

void CClockSpeedInit::Init()
{
}

void WriteMiniDump( const char * )
{
}

IMemAlloc *g_pMemAlloc = nullptr;
