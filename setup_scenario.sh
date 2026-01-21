#!/bin/bash

# setup_scenario.sh
# Creates a git repository and simulates two developers working on the calculator app.

echo "🎬 Setting up Git Conflict Scenario..."

# 1. Initialize Git if needed
if [ ! -d ".git" ]; then
    git init
    echo "Initialized git repository."
fi

# 2. Clean slate for the simulation files (in case running multiple times)
# We assume index.html, style.css, script.js are already present as the "Base" state.

git add index.html style.css script.js EXERCISE.md
git commit -m "chore: initial project structure"

# Save the base version of script.js to restore later for branches if needed, or just branch off here.
cp script.js script.js.bak

# ==========================================
# BRANCH 1: feature/math-logic
# ==========================================
echo "Drafting work for 'The Mathematician'..."
git checkout -b feature/math-logic

# Simulate implementation of Math Logic
cat > script.js <<EOF
/**
 * CALCULATOR APP
 * Branch: feature/math-logic
 */

// =========================================
// STATE MANAGEMENT
// =========================================
const state = {
    currentOperand: '0',
    previousOperand: '',
    operation: undefined
};

// =========================================
// DOM ELEMENTS
// =========================================
const currentOperandText = document.getElementById('current-operand');
const previousOperandText = document.getElementById('previous-operand');
const keypad = document.querySelector('.keypad');

function updateDisplay() {
    currentOperandText.innerText = state.currentOperand;
    if (state.operation != null) {
        previousOperandText.innerText = \`\${state.previousOperand} \${state.operation}\`;
    } else {
        previousOperandText.innerText = '';
    }
}

function appendNumber(number) {
    if (number === '0' && state.currentOperand === '0') return;
    if (state.currentOperand === '0') state.currentOperand = number;
    else state.currentOperand += number;
    updateDisplay();
}

function appendDecimal() {
    if (state.currentOperand.includes('.')) return;
    if (state.currentOperand === '') state.currentOperand = '0';
    state.currentOperand += '.';
    updateDisplay();
}

function clear() {
    state.currentOperand = '0';
    state.previousOperand = '';
    state.operation = undefined;
    updateDisplay();
}

// =========================================
// CORE MATH LOGIC (IMPLEMENTED)
// =========================================

function handleOperator(op) {
    if (state.currentOperand === '') return;
    if (state.previousOperand !== '') {
        compute();
    }
    state.operation = op;
    state.previousOperand = state.currentOperand;
    state.currentOperand = '';
    updateDisplay();
}

function compute() {
    let calculation;
    const prev = parseFloat(state.previousOperand);
    const current = parseFloat(state.currentOperand);
    if (isNaN(prev) || isNaN(current)) return;

    switch (state.operation) {
        case '+': calculation = prev + current; break;
        case '−': calculation = prev - current; break;
        case '×': calculation = prev * current; break;
        case '÷': calculation = prev / current; break;
        default: return;
    }
    state.currentOperand = calculation.toString();
    state.operation = undefined;
    state.previousOperand = '';
    updateDisplay();
}

function handleCalculate() {
    compute();
    updateDisplay();
}

// =========================================
// ADVANCED FEATURES (TODO)
// =========================================

function handlePercent() {
    console.log("TODO: handlePercent");
}

function handleToggleSign() {
    console.log("TODO: handleToggleSign");
}

// =========================================
// EVENT HANDLERS
// =========================================

if (keypad) {
    keypad.addEventListener('click', (e) => {
        const button = e.target.closest('button');
        if (!button) return;

        if (button.dataset.number) {
            appendNumber(button.dataset.number);
            return;
        }

        const action = button.dataset.action;
        const value = button.dataset.value;

        switch (action) {
            case 'decimal': appendDecimal(); break;
            case 'clear': clear(); break;
            case 'operator': handleOperator(value); break;
            case 'calculate': handleCalculate(); break;
            case 'percent': handlePercent(); break;
            case 'toggle-sign': handleToggleSign(); break;
        }
    });
}

updateDisplay();
EOF

git commit -am "feat: implement core math operators"

# ==========================================
# BRANCH 2: feature/advanced-ui
# ==========================================
echo "Drafting work for 'The Feature-Master'..."
git checkout main
git checkout -b feature/advanced-ui

# Simulate implementation of Features AND a different Compute style
cat > script.js <<EOF
/**
 * CALCULATOR APP
 * Branch: feature/advanced-ui
 */

// =========================================
// STATE MANAGEMENT
// =========================================
const state = {
    currentOperand: '0',
    previousOperand: '',
    operation: undefined,
    memory: 0 // New feature added here!
};

// =========================================
// DOM ELEMENTS
// =========================================
const currentOperandText = document.getElementById('current-operand');
const previousOperandText = document.getElementById('previous-operand');
const keypad = document.querySelector('.keypad');

function updateDisplay() {
    currentOperandText.innerText = state.currentOperand;
    // Enhanced display logic
    if (state.operation != null) {
        previousOperandText.innerText = \`\${state.previousOperand} \${state.operation}\`;
    } else {
        previousOperandText.innerText = '';
    }
}

function appendNumber(number) {
    if (number === '0' && state.currentOperand === '0') return;
    if (state.currentOperand === '0') state.currentOperand = number;
    else state.currentOperand += number;
    updateDisplay();
}

function appendDecimal() {
    if (state.currentOperand.includes('.')) return;
    state.currentOperand += '.';
    updateDisplay();
}

function clear() {
    state.currentOperand = '0';
    state.previousOperand = '';
    state.operation = undefined;
    updateDisplay();
}

// =========================================
// CORE MATH LOGIC
// =========================================

function handleOperator(op) {
    // Basic stub kept by intern B
    console.log("Operator clicked:", op);
}

// Note: Intern B decided to add Error Handling here, strictly!
function compute() {
    console.log("Computing safe result...");
    // Only verify we have numbers
    if (state.currentOperand === '' || state.previousOperand === '') return;
    
    // They didn't implement the switch case yet, just the safety check
    // This will conflict with Intern A's full implementation
}

function handleCalculate() {
    console.log("Calculate");
}

// =========================================
// ADVANCED FEATURES (IMPLEMENTED)
// =========================================

function handlePercent() {
    const current = parseFloat(state.currentOperand);
    if (isNaN(current)) return;
    state.currentOperand = (current / 100).toString();
    updateDisplay();
}

function handleToggleSign() {
    const current = parseFloat(state.currentOperand);
    if (isNaN(current)) return;
    state.currentOperand = (current * -1).toString();
    updateDisplay();
}

// =========================================
// EVENT HANDLERS
// =========================================

if (keypad) {
    keypad.addEventListener('click', (e) => {
        const button = e.target.closest('button');
        if (!button) return;

        if (button.dataset.number) {
            appendNumber(button.dataset.number);
            return;
        }

        const action = button.dataset.action;
        const value = button.dataset.value;

        switch (action) {
            case 'decimal': appendDecimal(); break;
            case 'clear': clear(); break;
            case 'operator': handleOperator(value); break;
            case 'calculate': handleCalculate(); break;
            case 'percent': handlePercent(); break;
            case 'toggle-sign': handleToggleSign(); break;
        }
    });
}

updateDisplay();
EOF

git commit -am "feat: implement percent, sign toggle and safety checks"

# Cleanup
git checkout main
# Restore the template for the main branch user
cp script.js.bak script.js
rm script.js.bak
git checkout script.js

echo ""
echo "✅ Scenario Created!"
echo "--------------------------------------------------------"
echo "Current Branch: $(git branch --show-current)"
echo "Available Branches:"
git branch
echo "--------------------------------------------------------"
echo "Instructions:"
echo "1. 'feature/math-logic' has the math implementation."
echo "2. 'feature/advanced-ui' has the extra buttons + conflicting compute() stub."
echo "3. Try merging both into main to see the fireworks!"
