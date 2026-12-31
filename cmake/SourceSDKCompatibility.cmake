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
