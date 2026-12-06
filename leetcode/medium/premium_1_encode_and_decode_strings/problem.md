# Encode and Decode Strings

Design an algorithm to encode a list of strings to a string. The encoded
string is then sent over the network and is decoded back to the original
list of strings.

Implement `encode` and `decode`:

- `encode(strs: list[str]) -> str` encodes a list of strings to a string.
- `decode(s: str) -> list[str]` decodes the string back to the original
  list of strings.

The encoded string must be able to handle any possible input, including
empty strings, strings containing the delimiter character you choose, and
strings of digits.

## Examples

Example 1:

    Input: ["lint","code","love","you"]
    Output: ["lint","code","love","you"]
    Explanation: One possible encode method is: "lint:;code:;love:;you"

Example 2:

    Input: ["we", "say", ":", "yes"]
    Output: ["we", "say", ":", "yes"]
    Explanation: One possible encode method is: "we:;say:;:::;yes"

Example 3:

    Input: ["123"]
    Output: ["123"]
    Explanation: The encoding must not confuse digit characters inside
    the strings with the length prefix.

## Constraints

- 0 <= strs.length <= 100
- 0 <= strs[i].length <= 200
- strs[i] contains any possible characters out of 256 valid ASCII
  characters.

## Follow-up

Could you write a stateless algorithm (one that does not rely on shared
state between encode and decode)?
