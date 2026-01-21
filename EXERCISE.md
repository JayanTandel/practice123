# Git Rebase & Merge Conflict Exercise

This project is a modular Calculator app designed to practice handling merge conflicts and rebasing.

## Structure

- `index.html`: The markup
- `style.css`: The styles
- `script.js`: The logic (Main area of focus)

## The Scenario

You have two interns (or split yourself into two roles) working on the same codebase simultaneously.

### Role 1: "The Mathematician" (Branch: `feature/math-logic`)

**Task:** Implement the core arithmetic.

1. Modify `script.js`.
2. Implement `handleOperator(op)`.
3. Implement `compute()` to handle `+`, `-`, `×`, `÷`.
4. Implement `handleCalculate()`.

### Role 2: "The Feature-Master" (Branch: `feature/advanced-ui`)

**Task:** Implement the helper buttons.

1. Modify `script.js`.
2. Implement `handlePercent()`.
3. Implement `handleToggleSign()`.
4. **CRITICAL:** Also add error handling to the `compute()` function (e.g. check for Divide by Zero).

## The Conflict

Since both roles will be modifying the `compute()` function area and potentially `state` management lines, you will encounter **merge conflicts**.

## Exercise Steps

1. **Setup**: Run `./setup_scenario.sh` to automatically generate the git repository, the main branch, and the two conflicting feature branches.
2. **Review**: Check `git log --graph --all --oneline` to see the diverging history.
3. **Attempt 1 (Merge)**:
   - Checkout `main`.
   - `git merge feature/math-logic` (Should go smoothly).
   - `git merge feature/advanced-ui` (**BOOM**: Conflict).
   - Resolve the conflict manually.
4. **Attempt 2 (Rebase) - Recommended for learning**:
   - Reset the repo (run the setup script again).
   - Checkout `feature/advanced-ui`.
   - `git rebase main` (or the implementation of math-logic if that went in first).
   - Resolve conflicts _during_ the rebase.
   - Fast-forward merge into main.

## How to Start

Run the helper script:

```bash
chmod +x setup_scenario.sh
./setup_scenario.sh
```
