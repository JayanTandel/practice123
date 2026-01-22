/**
 * CALCULATOR APP
 *
 * Instructions for Interns:
 * 1. This file is split into logical sections.
 * 2. Look for the "TODO" markers to implement functionality.
 * 3. Be careful when working on 'compute()' as it is a shared dependency.
 */

// =========================================
// STATE MANAGEMENT
// =========================================
const state = {
  currentOperand: "0",
  previousOperand: "",
  operation: undefined,
};

// =========================================
// DOM ELEMENTS
// =========================================
const currentOperandText = document.getElementById("current-operand");
const previousOperandText = document.getElementById("previous-operand");
const keypad = document.querySelector(".keypad");

// =========================================
// VIEW / UI UPDATES
// =========================================

/**
 * Updates the screen based on the current state variable.
 */
function updateDisplay() {
  currentOperandText.innerText = state.currentOperand;
  if (state.operation != null) {
    previousOperandText.innerText = `${state.previousOperand} ${state.operation}`;
  } else {
    previousOperandText.innerText = "";
  }
}

// =========================================
// INPUT HANDLING
// =========================================

/**
 * Appends a number to the current operand.
 */
function appendNumber(number) {
  if (number === "0" && state.currentOperand === "0") return;
  if (state.currentOperand === "0") {
    state.currentOperand = number;
  } else {
    state.currentOperand = state.currentOperand + number;
  }
  updateDisplay();
}

/**
 * Appends a decimal point if one doesn't already exist.
 */
function appendDecimal() {
  if (state.currentOperand.includes(".")) return;
  if (state.currentOperand === "") state.currentOperand = "0";
  state.currentOperand += ".";
  updateDisplay();
}

/**
 * Resets the calculator to default state.
 */
function clear() {
  state.currentOperand = "0";
  state.previousOperand = "";
  state.operation = undefined;
  updateDisplay();
}

// =========================================
// CORE MATH LOGIC (TODO: Intern A)
// =========================================

function handleOperator(op) {
  if (op === "-") op = "-";
  if (op === "*") op = "*";
  if (op === "/") op = "÷";

  if (state.operation !== undefined && 
      state.previousOperand !== "" && 
      state.currentOperand !== "" && 
      state.currentOperand !== "0" || state.currentOperand.includes(".")) {
  // TODO: Implement handleOperator
  // 1. Move currentOperand to previousOperand
  // 2. Set the operation
  console.log("TODO: handleOperator", op);

  if (state.operation === undefined && state.previousOperand !== "") {
    state.previousOperand = "";
  }

  state.previousOperand = state.currentOperand;
  state.operation = op;
}

function compute() {
  // TODO: Implement compute
  // 1. Parse floats
  // 2. Switch on operation (+, -, *, /)
  // 3. Handle divide by zero
  console.log("TODO: compute/calculate logic");
}

function handleCalculate() {
  // TODO: Implement handleCalculate
  // 1. Call compute()
  // 2. Update display
  console.log("TODO: handleCalculate");
}

// =========================================
// ADVANCED FEATURES (TODO: Intern B)
// =========================================

function handlePercent() {
  // TODO: Implement percent logic
  // e.g. 50% -> 0.5
<<<<<<< HEAD
  if (displayValue === '0' || displayValue === '') return;


  const currentValue = parseFloat(displayValue);
  const result = currentValue / 100;

  
  setDisplayValue(String(result));
=======
>>>>>>> main
  console.log("TODO: handlePercent");
}

function handleToggleSign() {
  // TODO: Implement sign toggle
  // e.g. 5 -> -5
  console.log("TODO: handleToggleSign");
}

// =========================================
// EVENT HANDLERS
// =========================================

if (keypad) {
  keypad.addEventListener("click", (e) => {
    const button = e.target.closest("button");
    if (!button) return;

    if (button.dataset.number) {
      appendNumber(button.dataset.number);
      return;
    }

    const action = button.dataset.action;
    const value = button.dataset.value;

    switch (action) {
      case "decimal":
        appendDecimal();
        break;
      case "clear":
        clear();
        break;
      case "operator":
        handleOperator(value);
        break;
      case "calculate":
        handleCalculate();
        break;
      case "percent":
        handlePercent();
        break;
      case "toggle-sign":
        handleToggleSign();
        break;
      default:
        console.warn("Unknown action:", action);
    }
  });
}

// Initial Render
updateDisplay();
