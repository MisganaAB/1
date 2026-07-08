# CASE_STUDY.md

# Case Study: Safe Division with Python Testing and Lean 4 Formal Verification

## Overview

Division is one of the most common operations in software systems. Although it appears simple, incorrect handling of edge cases—especially division by zero—can lead to runtime failures, application crashes, or incorrect program behavior.

This project compares two complementary approaches to ensuring correctness:

- **Python unit testing**, which validates expected behavior using a collection of test cases.
- **Lean 4 formal verification**, which proves correctness properties mathematically before the program can be executed.

---

# The Problem

The Python implementation performs division while checking for a zero denominator.

```python
def safe_divide(a: float, b: float) -> float:
    if b == 0:
        raise ValueError("Division by zero is not allowed")
    return a / b
```

The function correctly raises an exception when the denominator is zero and behaves as expected for the supplied test cases.

However, correctness depends on the implementation of the runtime check. If the check is accidentally removed or modified, the program may fail during execution.

---

# Limitations of Unit Testing

Unit testing improves software quality by checking representative inputs, but it cannot prove that a program is correct for every possible input.

The provided test suite verifies:

- positive numbers
- negative numbers
- decimal division
- zero numerator
- large values
- division by zero

Although these tests provide good coverage, they only evaluate a finite number of cases.

Potential issues that testing may miss include:

- untested input combinations
- future code modifications introducing regressions
- logical errors outside the tested scenarios
- assumptions that are never validated

Even a comprehensive test suite cannot examine every possible input.

---

# Formal Verification with Lean 4

The Lean implementation takes a different approach.

```lean
def safeDivide (a b : Nat) (h : b ≠ 0) : Nat :=
  a / b
```

Instead of checking at runtime whether the denominator is zero, the function requires a mathematical proof that the denominator is non-zero before it can be called.

If no proof exists, the program does not type-check.

This moves correctness from runtime to compile time.

---

# Proven Properties

The project formally proves several important properties.

## Denominator Cannot Be Zero

```lean
theorem denominator_not_zero
```

This theorem confirms that the supplied proof guarantees the denominator is non-zero.

As a result, every valid call to `safeDivide` satisfies this precondition.

---

## Division by One

```lean
theorem divide_by_one
```

This theorem proves that dividing any natural number by one always returns the original number.

Unlike a unit test, this proof is valid for **every** natural number, not just selected examples.

---

# Why Formal Verification Is Necessary

Testing answers the question:

> "Does the program work for these test cases?"

Formal verification answers a stronger question:

> "Is the program mathematically correct for all valid inputs?"

For safety-critical or correctness-critical software, this distinction is important.

Examples include:

- financial software
- medical devices
- aerospace systems
- operating systems
- cryptographic software

In these domains, missing a rare edge case can have serious consequences.

---

# How Lean 4 Eliminates Bugs

Lean 4 reduces entire classes of errors by encoding correctness requirements into the type system.

In this example:

- division by zero is impossible without violating the function's type
- invalid function calls are rejected during compilation
- proven theorems remain true regardless of future inputs
- mathematical guarantees replace assumptions made by testing

Instead of relying solely on runtime checks, the program is constructed so that incorrect usage cannot be expressed as valid code.

---

# Python Testing vs Lean 4 Verification

| Python Unit Testing | Lean 4 Formal Verification |
|---------------------|----------------------------|
| Checks selected inputs | Proves correctness for all valid inputs |
| Executes at runtime | Verified at compile time |
| May miss edge cases | Covers every case described by the proof |
| Detects bugs | Prevents entire classes of bugs |
| Requires continual maintenance of tests | Mathematical proofs remain valid unless definitions change |

---

# Conclusion

Python unit tests provide confidence that the implementation behaves correctly for representative inputs and help detect regressions during development. However, they cannot guarantee correctness for every possible execution.

Lean 4 complements testing by providing mathematical proofs of critical properties. By requiring proof that the denominator is non-zero before division can occur, it eliminates division-by-zero errors at the language level rather than relying solely on runtime checks.

Together, testing and formal verification provide a stronger assurance of software correctness than either approach alone: tests validate expected behavior in practice, while formal proofs establish correctness by construction.