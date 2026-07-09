# Logic Proofs and Safe Division Verification

## Overview

This repository contains examples of:

- **Lean 4 theorem proving** using propositional logic.
- **Python unit testing** for a safe division function.
- **Lean 4 formal verification** of a safe division implementation.

The project demonstrates how software correctness can be approached from two complementary perspectives:

- **Testing** (Python): verifies behavior on selected inputs.
- **Formal verification** (Lean 4): mathematically proves correctness properties for all valid inputs.

---

# Project Structure

```
.
├── README.md                 # Main documentation covering both tasks
├── task-1-logic-proofs/
│   └── Logic.lean            # Propositional logic exercises (T51–T510)
└── task-2-case-study/
    ├── python_impl.py        # Python implementation with unit tests
    ├── LeanImpl.lean         # Formal verification of safe division
    └── CASE_STUDY.md 

```

---

# Part 1: Lean 4 Logic Exercises

The `logic_proofs.lean` file contains ten theorem proofs demonstrating basic propositional logic in Lean 4.

### Covered Topics

- Conjunction (`∧`)
- Disjunction (`∨`)
- Implication (`→`)
- Negation (`¬`)
- Proof by introduction
- Proof by elimination
- Case analysis
- Contradiction
- Identity proofs

### Implemented Theorems

| Theorem | Description |
|----------|-------------|
| T51 | Construct `P ∧ Q` from `P` and `P → Q` |
| T52 | Derive `R` from conjunction assumptions |
| T53 | Produce both `Q` and `R` from `P` |
| T54 | Constant implication (`Q → P`) |
| T55 | Contrapositive reasoning |
| T56 | Reordering implications |
| T57 | Disjunction elimination |
| T58 | Proof by contradiction |
| T59 | Identity theorem (`P → P`) |
| T510 | Law of non-contradiction (`¬(P ∧ ¬P)`) |

These exercises provide practice with fundamental proof techniques in Lean 4.

---

# Part 2: Python Safe Division

The Python implementation provides a safe division function that prevents division by zero.

```python
def safe_divide(a: float, b: float) -> float:
    if b == 0:
        raise ValueError("Division by zero is not allowed")
    return a / b
```

## Features

- Floating-point division
- Input validation
- Raises a `ValueError` when dividing by zero

---

## Unit Tests

The project includes automated unit tests using Python's built-in `unittest` framework.

### Test Coverage

- Positive numbers
- Negative numbers
- Decimal results
- Zero numerator
- Large numbers
- Division by zero exception

Run the tests using:

```bash
python safe_divide.py
```

or

```bash
python -m unittest safe_divide.py
```

---

# Part 3: Lean 4 Safe Division Verification

The Lean implementation defines a safe integer division function whose correctness is enforced by the type system.

```lean
def safeDivide (a b : Nat) (h : b ≠ 0) : Nat :=
  a / b
```

Unlike the Python version, division by zero cannot occur because a proof that the denominator is non-zero is required before the function can be called.

---

## Verified Properties

### Denominator is Non-Zero

```lean
theorem denominator_not_zero
```

Confirms that the supplied proof of `b ≠ 0` is preserved.

---

### Division by One

```lean
theorem divide_by_one
```

Proves mathematically that dividing any natural number by one returns the original number.

---

# Testing vs Formal Verification

| Python Testing | Lean Formal Verification |
|----------------|--------------------------|
| Checks selected test cases | Proves properties for all valid inputs |
| Finds bugs | Guarantees correctness of proven properties |
| Runtime validation | Compile-time mathematical proof |
| Uses exceptions | Uses proof obligations |

---

# Requirements

## Python

- Python 3.9+
- unittest (included with Python)

Run:

```bash
python safe_divide.py
```

---

## Lean 4

Install Lean 4 using:

https://lean-lang.org/

Compile the Lean files with:

```bash
lake build
```

or open them in Visual Studio Code with the Lean 4 extension.

---

# Learning Objectives

This project demonstrates:

- Propositional logic in Lean 4
- Interactive theorem proving
- Constructive proofs
- Python unit testing
- Defensive programming
- Formal software verification
- The difference between testing and proving correctness

---
