#include "mathlib/math_pfns.h"

#include <cmath>

namespace {
float SourceSqrt( float value )
{
	return std::sqrt( value );
}
}

float ( *pfSqrt )( float ) = SourceSqrt;
