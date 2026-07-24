# Learning Guide

The purpose of this project is not only to produce a dashboard. It is to learn
how an analyst turns uncertain business data into trustworthy information.

## The learning loop

Use this loop for every task:

1. **Predict:** Write what you expect the result to be.
2. **Attempt:** Try the query or explanation yourself.
3. **Inspect:** Review the actual result.
4. **Explain:** Describe why the result occurred.
5. **Validate:** Check it using a second method.
6. **Record:** Save the lesson or decision.

## Before asking AI

Write three short items:

- What I am trying to answer
- What I already tried
- What part I do not understand

This makes AI a tutor and reviewer rather than a replacement for thinking.

## After receiving AI help

Do not immediately copy the solution. Instead:

1. Rewrite the idea in your own words.
2. Type the important SQL yourself.
3. Change one condition and predict the new result.
4. Explain the query line by line.
5. Confirm the output with a manual calculation or another query.

## Concepts you should be able to teach back

By the end of the project, you should be able to explain:

- Why a dashboard metric needs a business definition
- What the grain of a table means
- Difference between a row duplicate and a duplicated identifier
- Primary key versus foreign key
- One-to-many versus many-to-many joins
- Why joins can multiply money
- Fact table versus dimension table
- Raw, staging, and analytics layers
- `COUNT` versus `COUNT(DISTINCT ...)`
- Why null, zero, no, and unknown are different
- Why dashboard totals must be reconciled independently

## Suggested study order

1. SQL selection and filtering
2. Aggregation and grouping
3. Data cleaning expressions
4. Joins
5. Common table expressions
6. Window functions
7. Data modeling
8. KPI design
9. Dashboard design
10. QA and stakeholder communication

## Evidence of learning

For every phase, keep at least one item that shows your reasoning:

- A written explanation
- A query with comments
- A profiling result
- A diagram
- A before-and-after reconciliation
- A decision approved by the mentor

