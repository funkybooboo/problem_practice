# Divide Two Integers

Given two integers dividend and divisor, divide two integers without using
multiplication, division, and mod operator.

The integer division should truncate toward zero, which means losing its
fractional part. For example, 8.345 would be truncated to 8, and -2.7335
would be truncated to -2.

Return the quotient after dividing dividend by divisor.

Note: Assume we are dealing with an environment that could only store
integers within the 32-bit signed integer range: [-2^31, 2^31 - 1]. For
this problem, if the quotient is strictly greater than 2^31 - 1, then
return 2^31 - 1, and if the quotient is strictly less than -2^31, then
return -2^31.

## Examples

Example 1:

    Input: dividend = 10, divisor = 3
    Output: 3
    Explanation: 10/3 = 3.33333.. which is truncated to 3.

Example 2:

    Input: dividend = 7, divisor = -2
    Output: -3
    Explanation: 7/-2 = -3.5 which is truncated to -3.

Example 3:

    Input: dividend = -2147483648, divisor = -1
    Output: 2147483647
    Explanation: The result would be 2147483648, which exceeds the
    32-bit range, so it is clamped to 2147483647.

## Constraints

- -2^31 <= dividend, divisor <= 2^31 - 1
- divisor != 0
