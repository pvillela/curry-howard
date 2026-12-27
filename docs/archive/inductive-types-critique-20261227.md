@docs/archive/proposal-inductive-definitions-20261224.md describes what an inductive type is meant to be but does not contain a finitary definition of an inductive type. That's unacceptable.

Here's a draft. It's not great, but here it is:

Definition: A type $M$ is said to be inductive w.r.t. a list of expressions $L$, each of which stands for an element of $M$
or for a function with values in $M$, iff:
- Definition: An element $e$ of $M$ is said to be a constructor of $M$ w.r.t. $L$ iff $e$ is the value of an expression in $L$.
- Definition: A function $f$ with values in $M$ is said to be a constructor of $M$ w.r.t. $L$ iff $f$ is the value of an expression in $L$.
- Definition: A list $Q$ of elements of $M$ is said to be ***qualifying*** iff one of the following holds:
  1. $Q$ consists of a single item that is a constructor;
  2. $Q$ consists of a single item $e$ such that there is a constructor $f$ all of whose parameters are not of type $M$ and $e$ is the result of $f$ applied to some argument values;
  3. $Q$ = $e$,$Q'$, where $Q'$ is qualifying and there is a constructor $f$ such that $e$ is the result of $f$ applied to argument values all of which occur in $Q'$.
- Every element of $M$ is the head of a *qualifying* list.
- Every constructor is unique.
- Every constructor that is a function is injective.

I want you to review the entire document and ensure key definitions are properly stated and our finitary principles are adhered to.
