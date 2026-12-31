function( source_sdk_replace path old_text new_text marker )
	file( READ "${path}" content )
	string( FIND "${content}" "${marker}" marker_index )
	if( NOT marker_index EQUAL -1 )
		return()
	endif()

	string( FIND "${content}" "${old_text}" old_index )
	if( old_index EQUAL -1 )
		message( FATAL_ERROR "Cannot apply Source SDK compatibility change to ${path}" )
	endif()

	string( REPLACE "${old_text}" "${new_text}" content "${content}" )
	file( WRITE "${path}" "${content}" )
endfunction()

set( SOURCE_SDK_MATHLIB "${SOURCE_SDK_SRC}/public/mathlib/mathlib.h" )
source_sdk_replace( "${SOURCE_SDK_MATHLIB}"
	[=[#include "mathlib/math_pfns.h"
]=]
	[=[#include "mathlib/math_pfns.h"

#undef MINMAX_H
#include "minmax.h"
]=]
	"#undef MINMAX_H"
)
source_sdk_replace( "${SOURCE_SDK_MATHLIB}"
	"defined(__i386__) || defined(_M_IX86) || defined( PLATFORM_WINDOWS_PC64 )"
	"defined(__i386__) || defined(__x86_64__) || defined(_M_IX86) || defined( PLATFORM_WINDOWS_PC64 )"
	"defined(__x86_64__)"
)

set( SOURCE_SDK_THREADTOOLS "${SOURCE_SDK_SRC}/public/tier0/threadtools.h" )
source_sdk_replace( "${SOURCE_SDK_THREADTOOLS}"
[=[inline unsigned ThreadInterlockedExchangeSubtract( unsigned volatile *p, unsigned value )	{ return ThreadInterlockedExchangeAdd( (long volatile *)p, value ); }
inline unsigned ThreadInterlockedIncrement( unsigned volatile *p )	{ return ThreadInterlockedIncrement( (long volatile *)p ); }
inline unsigned ThreadInterlockedDecrement( unsigned volatile *p )	{ return ThreadInterlockedDecrement( (long volatile *)p ); }
inline unsigned ThreadInterlockedExchange( unsigned volatile *p, unsigned value )	{ return ThreadInterlockedExchange( (long volatile *)p, value ); }
inline unsigned ThreadInterlockedExchangeAdd( unsigned volatile *p, unsigned value )	{ return ThreadInterlockedExchangeAdd( (long volatile *)p, value ); }
inline unsigned ThreadInterlockedCompareExchange( unsigned volatile *p, unsigned value, unsigned comperand )	{ return ThreadInterlockedCompareExchange( (long volatile *)p, value, comperand ); }
inline bool ThreadInterlockedAssignIf( unsigned volatile *p, unsigned value, unsigned comperand )	{ return ThreadInterlockedAssignIf( (long volatile *)p, value, comperand ); }

inline int ThreadInterlockedExchangeSubtract( int volatile *p, int value )	{ return ThreadInterlockedExchangeAdd( (long volatile *)p, value ); }
inline int ThreadInterlockedIncrement( int volatile *p )	{ return ThreadInterlockedIncrement( (long volatile *)p ); }
inline int ThreadInterlockedDecrement( int volatile *p )	{ return ThreadInterlockedDecrement( (long volatile *)p ); }
inline int ThreadInterlockedExchange( int volatile *p, int value )	{ return ThreadInterlockedExchange( (long volatile *)p, value ); }
inline int ThreadInterlockedExchangeAdd( int volatile *p, int value )	{ return ThreadInterlockedExchangeAdd( (long volatile *)p, value ); }
inline int ThreadInterlockedCompareExchange( int volatile *p, int value, int comperand )	{ return ThreadInterlockedCompareExchange( (long volatile *)p, value, comperand ); }
inline bool ThreadInterlockedAssignIf( int volatile *p, int value, int comperand )	{ return ThreadInterlockedAssignIf( (long volatile *)p, value, comperand ); }]=]
[=[#if defined(POSIX) && defined(PLATFORM_64BITS)
inline unsigned ThreadInterlockedExchangeSubtract( unsigned volatile *p, unsigned value )	{ return __sync_fetch_and_add( p, -value ); }
inline unsigned ThreadInterlockedIncrement( unsigned volatile *p )	{ return __sync_add_and_fetch( p, 1 ); }
inline unsigned ThreadInterlockedDecrement( unsigned volatile *p )	{ return __sync_sub_and_fetch( p, 1 ); }
inline unsigned ThreadInterlockedExchange( unsigned volatile *p, unsigned value )	{ return __sync_lock_test_and_set( p, value ); }
inline unsigned ThreadInterlockedExchangeAdd( unsigned volatile *p, unsigned value )	{ return __sync_fetch_and_add( p, value ); }
inline unsigned ThreadInterlockedCompareExchange( unsigned volatile *p, unsigned value, unsigned comperand )	{ return __sync_val_compare_and_swap( p, comperand, value ); }
inline bool ThreadInterlockedAssignIf( unsigned volatile *p, unsigned value, unsigned comperand )	{ return __sync_bool_compare_and_swap( p, comperand, value ); }

inline int ThreadInterlockedExchangeSubtract( int volatile *p, int value )	{ return __sync_fetch_and_add( p, -value ); }
inline int ThreadInterlockedIncrement( int volatile *p )	{ return __sync_add_and_fetch( p, 1 ); }
inline int ThreadInterlockedDecrement( int volatile *p )	{ return __sync_sub_and_fetch( p, 1 ); }
inline int ThreadInterlockedExchange( int volatile *p, int value )	{ return __sync_lock_test_and_set( p, value ); }
inline int ThreadInterlockedExchangeAdd( int volatile *p, int value )	{ return __sync_fetch_and_add( p, value ); }
inline int ThreadInterlockedCompareExchange( int volatile *p, int value, int comperand )	{ return __sync_val_compare_and_swap( p, comperand, value ); }
inline bool ThreadInterlockedAssignIf( int volatile *p, int value, int comperand )	{ return __sync_bool_compare_and_swap( p, comperand, value ); }
#else
inline unsigned ThreadInterlockedExchangeSubtract( unsigned volatile *p, unsigned value )	{ return ThreadInterlockedExchangeAdd( (long volatile *)p, value ); }
inline unsigned ThreadInterlockedIncrement( unsigned volatile *p )	{ return ThreadInterlockedIncrement( (long volatile *)p ); }
inline unsigned ThreadInterlockedDecrement( unsigned volatile *p )	{ return ThreadInterlockedDecrement( (long volatile *)p ); }
inline unsigned ThreadInterlockedExchange( unsigned volatile *p, unsigned value )	{ return ThreadInterlockedExchange( (long volatile *)p, value ); }
inline unsigned ThreadInterlockedExchangeAdd( unsigned volatile *p, unsigned value )	{ return ThreadInterlockedExchangeAdd( (long volatile *)p, value ); }
inline unsigned ThreadInterlockedCompareExchange( unsigned volatile *p, unsigned value, unsigned comperand )	{ return ThreadInterlockedCompareExchange( (long volatile *)p, value, comperand ); }
inline bool ThreadInterlockedAssignIf( unsigned volatile *p, unsigned value, unsigned comperand )	{ return ThreadInterlockedAssignIf( (long volatile *)p, value, comperand ); }

inline int ThreadInterlockedExchangeSubtract( int volatile *p, int value )	{ return ThreadInterlockedExchangeAdd( (long volatile *)p, value ); }
inline int ThreadInterlockedIncrement( int volatile *p )	{ return ThreadInterlockedIncrement( (long volatile *)p ); }
inline int ThreadInterlockedDecrement( int volatile *p )	{ return ThreadInterlockedDecrement( (long volatile *)p ); }
inline int ThreadInterlockedExchange( int volatile *p, int value )	{ return ThreadInterlockedExchange( (long volatile *)p, value ); }
inline int ThreadInterlockedExchangeAdd( int volatile *p, int value )	{ return ThreadInterlockedExchangeAdd( (long volatile *)p, value ); }
inline int ThreadInterlockedCompareExchange( int volatile *p, int value, int comperand )	{ return ThreadInterlockedCompareExchange( (long volatile *)p, value, comperand ); }
inline bool ThreadInterlockedAssignIf( int volatile *p, int value, int comperand )	{ return ThreadInterlockedAssignIf( (long volatile *)p, value, comperand ); }
#endif]=]
	"#if defined(POSIX) && defined(PLATFORM_64BITS)"
)
source_sdk_replace( "${SOURCE_SDK_THREADTOOLS}"
	"sizeof(T) == sizeof(long)"
	"sizeof(T) == sizeof(int)"
	"COMPILE_TIME_ASSERT( sizeof(T) == sizeof(int) );"
)
source_sdk_replace( "${SOURCE_SDK_THREADTOOLS}"
	"ThreadInterlockedExchange((long *)&m_value, newValue)"
	"ThreadInterlockedExchange( &m_value, newValue )"
	"ThreadInterlockedExchange( &m_value, newValue )"
)
source_sdk_replace( "${SOURCE_SDK_THREADTOOLS}"
	"(long *)&m_value"
	"&m_value"
	"ThreadInterlockedExchangeAdd( &m_value, sizeof(T) )"
)
source_sdk_replace( "${SOURCE_SDK_THREADTOOLS}"
	"(long)newValue, (long)conditionValue"
	"newValue, conditionValue"
	"ThreadInterlockedAssignIf( &m_value, newValue, conditionValue )"
)
source_sdk_replace( "${SOURCE_SDK_THREADTOOLS}"
	"(long)add"
	"add"
	"ThreadInterlockedExchangeAdd( &m_value, add )"
)
source_sdk_replace( "${SOURCE_SDK_THREADTOOLS}"
	"CAutoLockT<MUTEX_TYPE>( const CAutoLockT<MUTEX_TYPE> & );"
	"CAutoLockT( const CAutoLockT<MUTEX_TYPE> & );"
	"CAutoLockT( const CAutoLockT<MUTEX_TYPE> & );"
)

set( SOURCE_SDK_UTLBLOCKMEMORY "${SOURCE_SDK_SRC}/public/tier1/utlblockmemory.h" )
source_sdk_replace( "${SOURCE_SDK_UTLBLOCKMEMORY}"
	"#include \"tier0/memdbgon.h\""
	"#include \"tier0/memdbgon.h\"\n\n#include <utility>"
	"#include <utility>"
)
source_sdk_replace( "${SOURCE_SDK_UTLBLOCKMEMORY}"
	"swap( m_nBlocks, mem.m_nBlocks );"
	"std::swap( m_nBlocks, mem.m_nBlocks );"
	"std::swap( m_nBlocks, mem.m_nBlocks );"
)
source_sdk_replace( "${SOURCE_SDK_UTLBLOCKMEMORY}"
	"swap( m_nIndexMask, mem.m_nIndexMask );"
	"std::swap( m_nIndexMask, mem.m_nIndexMask );"
	"std::swap( m_nIndexMask, mem.m_nIndexMask );"
)
source_sdk_replace( "${SOURCE_SDK_UTLBLOCKMEMORY}"
	"swap( m_nIndexShift, mem.m_nIndexShift );"
	"std::swap( m_nIndexShift, mem.m_nIndexShift );"
	"std::swap( m_nIndexShift, mem.m_nIndexShift );"
)

set( SOURCE_SDK_STRTOOLS "${SOURCE_SDK_SRC}/tier1/strtools.cpp" )
source_sdk_replace( "${SOURCE_SDK_STRTOOLS}"
	"if ( conv_t > 0 )"
	"if ( conv_t != (iconv_t)-1 )"
	"if ( conv_t != (iconv_t)-1 )"
)

set( SOURCE_SDK_MEMOVERRIDE "${SOURCE_SDK_SRC}/public/tier0/memoverride.cpp" )
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[#include "tier0/dbg.h"
#include "tier0/memalloc.h"
#include <string.h>
#include <stdio.h>
#include "memdbgoff.h"

#ifdef _WIN32
// ARG: crtdbg is necessary for certain definitions below,
// but it also redefines malloc as a macro in release.
// To disable this, we gotta define _DEBUG before including it.. BLEAH!
#define _DEBUG 1
#include "crtdbg.h"
#ifdef NDEBUG
#undef _DEBUG
#endif

// Turn this back off in release mode.
#ifdef NDEBUG
#undef _DEBUG
#endif
#elif POSIX
#define __cdecl
#endif]=]
[=[#ifdef _WIN32
// ARG: crtdbg is necessary for certain definitions below,
// but it also redefines malloc as a macro in release.
// To disable this, we gotta define _DEBUG before including it.. BLEAH!
#define _DEBUG 1
#include "crtdbg.h"
#ifdef NDEBUG
#undef _DEBUG
#endif

// Turn this back off in release mode.
#ifdef NDEBUG
#undef _DEBUG
#endif
#elif POSIX
#define __cdecl
#endif

#include "tier0/dbg.h"
#include "tier0/memalloc.h"
#include <string.h>
#include <stdio.h>
#include "memdbgoff.h"
]=]
	"#include \"memdbgoff.h\"\n\n#if defined(_WIN32) && !defined(_X360)"
)
set( SOURCE_SDK_TRAILING_SPACE " " )
set( SOURCE_SDK_MEMOVERRIDE_ALLOC_CALL_OLD
	"#if _MSC_VER >= 1400\n#define ALLOC_CALL _CRTNOALIAS _CRTRESTRICT${SOURCE_SDK_TRAILING_SPACE}\n#define FREE_CALL _CRTNOALIAS${SOURCE_SDK_TRAILING_SPACE}\n#else\n#define ALLOC_CALL\n#define FREE_CALL\n#endif"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
	"${SOURCE_SDK_MEMOVERRIDE_ALLOC_CALL_OLD}"
[=[#if _MSC_VER >= 1900
#define SUPPRESS_INVALID_PARAMETER_NO_INFO
#define ALLOC_CALL __declspec(restrict)
#define FREE_CALL
#elif _MSC_VER >= 1400
#define ALLOC_CALL _CRTNOALIAS _CRTRESTRICT
#define FREE_CALL _CRTNOALIAS
#else
#define ALLOC_CALL
#define FREE_CALL
#endif]=]
	"#define SUPPRESS_INVALID_PARAMETER_NO_INFO"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[#ifdef _WIN64
void* __cdecl _malloc_base( size_t nSize )
{
	return AllocUnattributed( nSize );
}
#else
void *_malloc_base( size_t nSize )
{
	return AllocUnattributed( nSize );
}
#endif

void *_calloc_base( size_t nSize )
{
	void *pMem = AllocUnattributed( nSize );
	memset(pMem, 0, nSize);
	return pMem;
}

void *_realloc_base( void *pMem, size_t nSize )
{
	return ReallocUnattributed( pMem, nSize );
}

void *_recalloc_base( void *pMem, size_t nSize )
{
	void *pMemOut = ReallocUnattributed( pMem, nSize );
	memset(pMemOut, 0, nSize);
	return pMemOut;
}]=]
[=[#ifdef _WIN64
#if defined(_MSC_VER) && _MSC_VER >= 1900
_CRTRESTRICT
#endif
void* __cdecl _malloc_base( size_t nSize )
{
	return AllocUnattributed( nSize );
}
#else
ALLOC_CALL void *_malloc_base( size_t nSize )
{
	return AllocUnattributed( nSize );
}
#endif

#if defined(_MSC_VER) && _MSC_VER >= 1900
ALLOC_CALL void *_calloc_base( size_t nCount, size_t nSize )
{
	void *pMem = AllocUnattributed( nSize * nCount );
	memset(pMem, 0, nSize * nCount);
	return pMem;
}
#else
void *_calloc_base( size_t nSize )
{
	void *pMem = AllocUnattributed( nSize );
	memset(pMem, 0, nSize);
	return pMem;
}
#endif

ALLOC_CALL void *_realloc_base( void *pMem, size_t nSize )
{
	return ReallocUnattributed( pMem, nSize );
}

#if defined(_MSC_VER) && _MSC_VER >= 1920
ALLOC_CALL void *_recalloc_base( void *pMem, size_t nCount, size_t nSize )
{
	void *pMemOut = ReallocUnattributed( pMem, nSize * nCount );
	if ( !pMem )
		memset( pMemOut, 0, nSize * nCount );
	return pMemOut;
}
#else
ALLOC_CALL void *_recalloc_base( void *pMem, size_t nSize )
{
	void *pMemOut = ReallocUnattributed( pMem, nSize );
	if ( !pMem )
		memset( pMemOut, 0, nSize );
	return pMemOut;
}
#endif]=]
	"#if defined(_MSC_VER) && _MSC_VER >= 1920"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[void * __cdecl _calloc_crt(size_t count, size_t size)
{
	return _calloc_base( count * size );
}]=]
[=[void * __cdecl _calloc_crt(size_t count, size_t size)
{
#if defined(_MSC_VER) && _MSC_VER >= 1900
	return _calloc_base( count, size );
#else
	return _calloc_base( count * size );
#endif
}]=]
	"return _calloc_base( count, size );"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[void * __cdecl _recalloc_crt(void *ptr, size_t count, size_t size)
{
	return _recalloc_base( ptr, size * count );
}]=]
[=[void * __cdecl _recalloc_crt(void *ptr, size_t count, size_t size)
{
#if defined(_MSC_VER) && _MSC_VER >= 1920
	return _recalloc_base( ptr, count, size );
#else
	return _recalloc_base( ptr, size * count );
#endif
}]=]
	"return _recalloc_base( ptr, count, size );"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[ALLOC_CALL void * __cdecl _recalloc ( void * memblock, size_t count, size_t size )
{
	void *pMem = ReallocUnattributed( memblock, size * count );
	memset( pMem, 0, size * count );
	return pMem;
}]=]
[=[ALLOC_CALL void * __cdecl _recalloc ( void * memblock, size_t count, size_t size )
{
	void *pMem = ReallocUnattributed( memblock, size * count );
	if ( !memblock )
		memset( pMem, 0, size * count );
	return pMem;
}]=]
	"if ( !memblock )"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[size_t _msize_base( void *pMem )
{
	return g_pMemAlloc->GetSize(pMem);
}]=]
[=[#if defined(_MSC_VER) && _MSC_VER >= 1930
size_t _msize_base( void *pMem ) noexcept
#else
size_t _msize_base( void *pMem )
#endif
{
	return g_pMemAlloc->GetSize(pMem);
}]=]
	"size_t _msize_base( void *pMem ) noexcept"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[#define AFNAME(var) __p_ ## var
#define AFRET(var)  &var

int _crtDbgFlag = _CRTDBG_ALLOC_MEM_DF;]=]
[=[#define AFNAME(var) __p_##var
#define AFRET(var)  &var
#if defined(_crtDbgFlag)
#undef _crtDbgFlag
#endif
#if defined(_crtBreakAlloc)
#undef _crtBreakAlloc
#endif

int _crtDbgFlag = _CRTDBG_ALLOC_MEM_DF;]=]
	"#undef _crtDbgFlag"
)
set( SOURCE_SDK_MEMOVERRIDE_VCRT_REPORT_OLD [=[int __cdecl _VCrtDbgReportA( int nRptType, const wchar_t * szFile, int nLine,@SOURCE_SDK_TRAILING_SPACE@
							 const wchar_t * szModule, const wchar_t * szFormat, va_list arglist )
{
	Assert(0);
	return 0;
}]=] )
string( CONFIGURE "${SOURCE_SDK_MEMOVERRIDE_VCRT_REPORT_OLD}" SOURCE_SDK_MEMOVERRIDE_VCRT_REPORT_OLD @ONLY )
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
	"${SOURCE_SDK_MEMOVERRIDE_VCRT_REPORT_OLD}"
[=[#if _MSC_VER >= 1900
int __cdecl _VCrtDbgReportA( int nRptType, void *ReturnAddress, const char *szFile, int nLine,
							 const char *szModule, const char *szFormat, va_list arglist )
{
	Assert(0);
	return 0;
}
#else
int __cdecl _VCrtDbgReportA( int nRptType, const wchar_t *szFile, int nLine,
							 const wchar_t *szModule, const wchar_t *szFormat, va_list arglist )
{
	Assert(0);
	return 0;
}
#endif]=]
	"int __cdecl _VCrtDbgReportA( int nRptType, void *ReturnAddress"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[size_t __cdecl _CrtSetDebugFillThreshold( size_t _NewDebugFillThreshold)
{
	assert(0);
    return 0;
}

//===========================================
// NEW!!! 64-bit

char * __cdecl _strdup ( const char * string )
{
	int nSize = (int)strlen(string) + 1;
	// Check for integer underflow.
	if ( nSize <= 0 )
		return NULL;
	char *pCopy = (char*)AllocUnattributed( nSize );
	if ( pCopy )
		memcpy( pCopy, string, nSize );
	return pCopy;
}]=]
[=[#if _MSC_VER < 1900
size_t __cdecl _CrtSetDebugFillThreshold( size_t _NewDebugFillThreshold)
{
	assert(0);
    return 0;
}

//===========================================
// NEW!!! 64-bit

char * __cdecl _strdup ( const char * string )
{
	int nSize = (int)strlen(string) + 1;
	// Check for integer underflow.
	if ( nSize <= 0 )
		return NULL;
	char *pCopy = (char*)AllocUnattributed( nSize );
	if ( pCopy )
		memcpy( pCopy, string, nSize );
	return pCopy;
}
#endif]=]
	"#if _MSC_VER < 1900"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
[=[wchar_t * __cdecl _wcsdup_dbg ( const wchar_t * string, int nBlockUse, const char * szFileName, int nLine )
{
	Assert(0);
	return 0;
}

wchar_t * __cdecl _wcsdup ( const wchar_t * string )
{
	Assert(0);
	return 0;
}]=]
[=[#if _MSC_VER < 1900
wchar_t * __cdecl _wcsdup_dbg ( const wchar_t * string, int nBlockUse, const char * szFileName, int nLine )
{
	Assert(0);
	return 0;
}

wchar_t * __cdecl _wcsdup ( const wchar_t * string )
{
	Assert(0);
	return 0;
}
#endif]=]
	"#if _MSC_VER < 1900\nwchar_t * __cdecl _wcsdup_dbg"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
	"#define MAX_LANG_LEN        64"
	"#if _MSC_VER < 1900\n#define MAX_LANG_LEN        64"
	"#if _MSC_VER < 1900\n#define MAX_LANG_LEN"
)
source_sdk_replace( "${SOURCE_SDK_MEMOVERRIDE}"
	"#pragma warning(push)\n#pragma warning(disable: 4483)"
	"#endif // _MSC_VER < 1900\n\n#pragma warning(push)\n#pragma warning(disable: 4483)"
	"#endif // _MSC_VER < 1900\n\n#pragma warning(push)"
)
