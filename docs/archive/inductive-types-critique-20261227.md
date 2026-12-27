# Critique of the proposal on inductive definitions, with a corrected definition

**Note.** The critique and the draft definition are the author's. Claude corrected the draft on
2026-12-27, at the author's request: the sections "Corrected definition" and "What was corrected"
are by Claude. The author's text stands unchanged in the last section.

**The critique.** The [proposal](proposal-inductive-definitions-20261224.md) describes what an
inductive type is meant to be, but does not contain a finitary definition of it. This is right.
[Chapter 4](../04-inductive-types.md) replaces the proposal.

## Corrected definition

The exact form is in chapter 4 (§4.2, §4.4 and §4.5). Here, $M$ is an expression
$(\mu x : \mathsf U_i.\ B),$ where $B$ is a constructor list. $B$ takes the place of $L$ in the
draft.

1. **Inductive type.** $M$ is an *inductive type* in the context $\Gamma$ if the judgment
   $\Gamma \vdash M : \mathsf U_i$ is derivable (Definition 4.4).
2. **Constructor.** The *constructors* of $M$ are the expressions $(\mathsf c_j\ M),$ where $j$ is
   smaller than the number of entries of $B.$
3. **Qualifying list.** A finite list $Q$ of expressions is *qualifying* if one of these statements
   is true:
   - $Q$ is empty;
   - $Q$ is $e :: Q',$ where $Q'$ is qualifying, and $e$ is a constructor applied to all its
     arguments. Each argument that has to be an element of $M$ occurs in $Q'.$ For each other
     argument, the judgment that it has the required type is derivable.
4. **Built element.** An expression is a *built element* of $M$ if it is the head of a qualifying
   list (Definition 4.5).

A constructor without arguments is included in 3: then there is nothing to require of the arguments.
Chapter 4 uses the general notion of a *construction* (Definition 1.19) in place of the qualifying
list. A construction has the same entries in the opposite order. Definition 4.5 also contains a
condition on the variable $x,$ which prevents confusion of variables.

**What is proved, and not part of the definition:**

| Statement of the draft | What becomes of it |
|---|---|
| Every element of $M$ is the head of a qualifying list. | For built elements, this is their definition. For all elements, it is replaced by induction, which the recursor gives in $\mathbf T$ (Theorem 4.4, first row). |
| Every constructor is unique. | Different constructors have different values. This is proved for built elements (Lemma 4.1), and in $\mathbf T$ for all elements of the numbers and the formulas (Theorems 4.4 and 4.5). |
| Every constructor that is a function is injective. | It is proved in the same places. |

## What was corrected

1. **Free generation is a theorem.** The draft makes it the definition of "inductive". But to say that
   *every element* of $M$ is reached is to speak about all elements of a type, and not about strings
   of signs. So it cannot be a definition in the Description. The corrected definition speaks only
   about expressions and derivations.
2. **Expressions, not values.** The draft speaks of elements that are the value of an expression. In
   the Description, there are only the expressions.
3. **More than one constant.** In the draft, a constant can stand only in a list with a single entry.
   So if $f$ takes two elements of $M,$ and $a$ and $b$ are different constants, $f\ a\ b$ is
   never the head of a qualifying list.
4. **Arguments of other types.** Item 3 of the draft requires that *all* arguments occur in $Q'.$ But
   $Q'$ contains only elements of $M.$ So a constructor with an argument of another type and one of
   type $M,$ such as the one that puts a number in front of a list, could never be used in item 3.
5. **"Every constructor is unique"** does not say that no element is the value of two different
   constructors, which is what is needed.
6. **Functions as arguments.** An argument can be a function with values in $M,$ as for trees with a
   branch for each number. Its values can be infinitely many different elements, which do not fit in
   a finite list. The corrected definition treats such a function as an argument of another type.
   What holds for all elements of such a type is proved in $\mathbf T,$ with the recursor.

## The author's text of 2026-12-27, unchanged

> @docs/archive/proposal-inductive-definitions-20261224.md describes what an inductive type is meant to be but does not contain a finitary definition of an inductive type. That's unacceptable.
>
> Here's a draft. It's not great, but here it is:
>
> Definition: A type $M$ is said to be inductive w.r.t. a list of expressions $L$, each of which stands for an element of $M$
> or for a function with values in $M$, iff:
> - Definition: An element $e$ of $M$ is said to be a constructor of $M$ w.r.t. $L$ iff $e$ is the value of an expression in $L$.
> - Definition: A function $f$ with values in $M$ is said to be a constructor of $M$ w.r.t. $L$ iff $f$ is the value of an expression in $L$.
> - Definition: A list $Q$ of elements of $M$ is said to be ***qualifying*** iff one of the following holds:
>   1. $Q$ consists of a single item that is a constructor;
>   2. $Q$ consists of a single item $e$ such that there is a constructor $f$ all of whose parameters are not of type $M$ and $e$ is the result of $f$ applied to some argument values;
>   3. $Q$ = $e$,$Q'$, where $Q'$ is qualifying and there is a constructor $f$ such that $e$ is the result of $f$ applied to argument values all of which occur in $Q'$.
> - Every element of $M$ is the head of a *qualifying* list.
> - Every constructor is unique.
> - Every constructor that is a function is injective.
>
> I want you to review the entire document and ensure key definitions are properly stated and our finitary principles are adhered to.
