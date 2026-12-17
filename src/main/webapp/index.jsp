<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>VIHAN Calculator</title>
<style>
    :root {
        color-scheme: light;
        --ink: #17364a;
        --blue: #204e67;
        --blue-dark: #16394e;
        --surface: #ffffff;
        --page: #e7f4f6;
        --muted: #627985;
        --accent: #f0a52b;
        --border: #d7e5e9;
    }

    * { box-sizing: border-box; }

    body {
        margin: 0;
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        color: var(--ink);
        background: var(--page);
        font-family: Arial, Helvetica, sans-serif;
    }

    .site-header {
        padding: 18px 20px;
        color: white;
        background: var(--blue-dark);
        text-align: center;
    }

    .site-header h1 {
        margin: 0;
        font-size: 1.25rem;
        font-weight: 600;
        letter-spacing: .02em;
    }

    main {
        display: flex;
        width: min(100% - 48px, 1120px);
        margin: 40px auto;
        flex: 1;
        align-items: center;
    }

    .workspace {
        display: grid;
        width: 100%;
        grid-template-columns: minmax(0, 1fr) minmax(380px, .95fr);
        align-items: center;
        gap: clamp(36px, 6vw, 84px);
    }

    .welcome {
        max-width: 500px;
        padding: 18px 0;
    }

    .eyebrow {
        display: inline-flex;
        align-items: center;
        gap: 9px;
        margin-bottom: 18px;
        color: #507080;
        font-size: .76rem;
        font-weight: 700;
        letter-spacing: .14em;
        text-transform: uppercase;
    }

    .eyebrow::before {
        width: 24px;
        height: 2px;
        background: var(--accent);
        content: "";
    }

    .welcome h2 {
        margin: 0;
        color: var(--blue-dark);
        font-size: clamp(1.8rem, 2.8vw, 2.3rem);
        font-weight: 700;
        letter-spacing: -.03em;
        line-height: 1.15;
    }

    .welcome-copy {
        max-width: 440px;
        margin: 10px 0 20px;
        color: #58727e;
        font-size: .92rem;
        line-height: 1.55;
    }

    .katha-book {
        padding: 22px;
        border: 1px solid #d5e5e8;
        border-radius: 16px;
        background: var(--surface);
        box-shadow: 0 12px 30px #17364a12;
    }

    .book-heading {
        display: flex;
        align-items: flex-start;
        justify-content: space-between;
        gap: 12px;
    }

    .book-count {
        flex: 0 0 auto;
        padding: 7px 10px;
        border-radius: 999px;
        color: #355565;
        background: #e7f2f4;
        font-size: .78rem;
        font-weight: 700;
    }

    .katha-form {
        display: grid;
        gap: 12px;
    }

    .katha-field label {
        display: block;
        margin-bottom: 6px;
        color: #314f5d;
        font-size: .84rem;
        font-weight: 600;
    }

    .katha-field input,
    .katha-field textarea {
        width: 100%;
        min-height: 42px;
        padding: 9px 11px;
        border: 1px solid #cbdce0;
        border-radius: 8px;
        color: var(--ink);
        background: #fbfdfd;
        font: inherit;
        font-size: .9rem;
    }

    .katha-field textarea {
        min-height: 68px;
        resize: vertical;
    }

    .katha-field input:focus,
    .katha-field textarea:focus {
        outline: 3px solid #4d9dc455;
        outline-offset: 2px;
    }

    .katha-submit {
        min-height: 44px;
        border: 0;
        border-radius: 8px;
        color: white;
        background: var(--blue);
        font: inherit;
        font-size: .9rem;
        font-weight: 700;
        cursor: pointer;
    }

    .katha-submit:hover { background: var(--blue-dark); }
    .katha-submit:disabled { cursor: not-allowed; opacity: .6; }

    .storage-note {
        margin: 12px 0 0;
        color: #71858e;
        font-size: .75rem;
        line-height: 1.5;
    }

    .book-message {
        margin: 10px 0 0;
        color: #a12e2e;
        font-size: .82rem;
        line-height: 1.45;
    }

    .book-message-success { color: #26734d; }

    .customer-list {
        display: grid;
        max-height: 280px;
        gap: 9px;
        margin-top: 16px;
        overflow-y: auto;
    }

    .customer-empty {
        padding: 15px 12px;
        border: 1px dashed #cbdce0;
        border-radius: 9px;
        color: #71858e;
        font-size: .85rem;
        text-align: center;
    }

    .customer-card {
        padding: 12px;
        border: 1px solid #d8e6e9;
        border-radius: 10px;
        background: #f8fbfc;
    }

    .customer-card-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
    }

    .customer-card h3 {
        min-width: 0;
        margin: 0;
        overflow-wrap: anywhere;
        color: #234a5d;
        font-size: .9rem;
    }

    .customer-phone,
    .customer-notes {
        margin: 6px 0 0;
        color: #71858e;
        font-size: .8rem;
        line-height: 1.45;
        overflow-wrap: anywhere;
    }

    .customer-remove {
        flex: 0 0 auto;
        padding: 5px 8px;
        border: 1px solid #e4c9c7;
        border-radius: 7px;
        color: #9a3e38;
        background: white;
        font: inherit;
        font-size: .74rem;
        cursor: pointer;
    }

    .calculator-column {
        width: 100%;
        max-width: 500px;
        justify-self: end;
    }

    .mode-tabs {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 5px;
        padding: 5px;
        margin-bottom: 12px;
        border-radius: 12px;
        background: #d4e8eb;
    }

    .mode-tab {
        min-height: 42px;
        border: 0;
        border-radius: 9px;
        color: #3d5a67;
        background: transparent;
        font: inherit;
        font-weight: 600;
        cursor: pointer;
    }

    .mode-tab[aria-selected="true"] {
        color: white;
        background: var(--blue);
        box-shadow: 0 2px 6px #17364a25;
    }

    .panel {
        padding: 22px;
        border: 1px solid #d5e5e8;
        border-radius: 16px;
        background: var(--surface);
        box-shadow: 0 12px 30px #17364a12;
    }

    [hidden] { display: none !important; }

    .display {
        display: block;
        width: 100%;
        min-height: 72px;
        padding: 14px 16px;
        margin-bottom: 12px;
        overflow: hidden;
        border: 1px solid var(--border);
        border-radius: 10px;
        color: #102f41;
        background: #f7fbfc;
        font-size: 2rem;
        text-align: right;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .keypad {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        gap: 8px;
    }

    .key {
        min-height: 53px;
        border: 1px solid #cad9dd;
        border-radius: 9px;
        color: var(--ink);
        background: #f6fafb;
        font: inherit;
        font-size: 1.08rem;
        font-weight: 600;
        cursor: pointer;
        transition: background .15s, transform .15s;
    }

    .key:hover { background: #e8f2f4; }
    .key:active { transform: scale(.97); }
    .key.utility { background: #e7eff1; }
    .key.operator { background: #d9e8ec; }
    .key.equals {
        border-color: #df941c;
        color: #352300;
        background: var(--accent);
    }
    .key.equals:hover { background: #f5b84f; }

    .field { margin-bottom: 16px; }

    .field label {
        display: block;
        margin-bottom: 7px;
        color: #314f5d;
        font-size: .9rem;
        font-weight: 600;
    }

    .field input {
        width: 100%;
        min-height: 46px;
        padding: 10px 12px;
        border: 1px solid #cbdce0;
        border-radius: 8px;
        color: var(--ink);
        background: #fbfdfd;
        font: inherit;
    }

    .field input:focus, button:focus-visible {
        outline: 3px solid #4d9dc455;
        outline-offset: 2px;
    }

    .rate-toggle {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 7px;
        margin-bottom: 16px;
    }

    .rate-option {
        min-height: 42px;
        border: 1px solid #cbdce0;
        border-radius: 8px;
        color: #355565;
        background: #f7fbfc;
        font: inherit;
        font-weight: 600;
        cursor: pointer;
    }

    .rate-option[aria-pressed="true"] {
        border-color: var(--blue);
        color: white;
        background: var(--blue);
    }

    .hint {
        margin: -5px 0 16px;
        color: var(--muted);
        font-size: .82rem;
        line-height: 1.45;
    }

    .primary-button {
        width: 100%;
        min-height: 48px;
        border: 0;
        border-radius: 9px;
        color: white;
        background: var(--blue);
        font: inherit;
        font-weight: 700;
        cursor: pointer;
    }

    .primary-button:hover { background: var(--blue-dark); }

    .result {
        margin-top: 16px;
        padding: 14px;
        border-radius: 9px;
        background: #edf6f7;
        line-height: 1.55;
    }

    .result strong { color: #173f55; }
    .result-error { color: #a12e2e; background: #fff1f0; }

    footer {
        padding: 14px 20px;
        color: #dbe8eb;
        background: #24343a;
        text-align: center;
        font-size: .78rem;
    }

    @media (max-width: 900px) {
        main { width: min(100% - 32px, 560px); margin: 28px auto; }
        .workspace { grid-template-columns: 1fr; gap: 24px; }
        .welcome { max-width: none; padding: 0; text-align: left; }
        .welcome-copy { margin: 8px 0 16px; }
        .calculator-column { justify-self: center; }
        .panel, .katha-book { padding: 17px; }
        .key { min-height: 49px; }
    }

    @media (max-width: 420px) {
        main { width: min(100% - 24px, 430px); margin: 22px auto; }
        .welcome h2 { font-size: 1.8rem; }
    }
</style>
</head>
<body>
<header class="site-header">
    <h1>VIHAN Calculator</h1>
</header>

<main>
    <div class="workspace">
        <section class="welcome" aria-labelledby="welcome-title">
            <div class="katha-book">
                <div class="book-heading">
                    <div>
                        <span class="eyebrow">CUSTOMER RECORDS</span>
                        <h2 id="welcome-title">Katha Book</h2>
                    </div>
                    <span class="book-count" id="customer-count" aria-live="polite">0 customers</span>
                </div>
                <p class="welcome-copy">Keep a simple contact book for your customers.</p>

                <form class="katha-form" id="customer-form">
                    <div class="katha-field">
                        <label for="customer-name">Customer name</label>
                        <input id="customer-name" name="customerName" type="text"
                               maxlength="80" autocomplete="name" required>
                    </div>
                    <div class="katha-field">
                        <label for="customer-phone">Phone number <span>(optional)</span></label>
                        <input id="customer-phone" name="customerPhone" type="tel"
                               maxlength="30" autocomplete="tel">
                    </div>
                    <div class="katha-field">
                        <label for="customer-notes">Address or notes <span>(optional)</span></label>
                        <textarea id="customer-notes" name="customerNotes" maxlength="300"
                                  rows="2"></textarea>
                    </div>
                    <button class="katha-submit" id="customer-submit" type="submit">Add customer</button>
                </form>

                <p class="storage-note">Saved in this browser on this device only. Records are not encrypted, backed up, or shared; clearing browser site data removes them.</p>
                <p class="book-message" id="book-message" role="alert" hidden></p>
                <div class="customer-list" id="customer-list" aria-label="Saved customers" aria-live="polite">
                    <p class="customer-empty" id="customer-empty">No customers saved yet.</p>
                </div>
            </div>
        </section>

        <section class="calculator-column" aria-label="VIHAN calculators">
            <div class="mode-tabs" role="tablist" aria-label="Calculator type">
                <button class="mode-tab" id="standard-tab" type="button" role="tab"
                        aria-selected="true" aria-controls="standard-panel">Standard Calculator</button>
                <button class="mode-tab" id="interest-tab" type="button" role="tab"
                        aria-selected="false" aria-controls="interest-panel">Interest Calculator</button>
            </div>

            <section class="panel" id="standard-panel" role="tabpanel" aria-labelledby="standard-tab">
                <output class="display" id="calculator-display" aria-live="polite">0</output>
                <div class="keypad" aria-label="Calculator keypad">
                    <button class="key utility" type="button" data-action="clear">AC</button>
                    <button class="key utility" type="button" data-action="sign" aria-label="Change sign">±</button>
                    <button class="key utility" type="button" data-action="percent">%</button>
                    <button class="key operator" type="button" data-operator="/" aria-label="Divide">÷</button>

                    <button class="key" type="button" data-digit="7">7</button>
                    <button class="key" type="button" data-digit="8">8</button>
                    <button class="key" type="button" data-digit="9">9</button>
                    <button class="key operator" type="button" data-operator="*" aria-label="Multiply">×</button>

                    <button class="key" type="button" data-digit="4">4</button>
                    <button class="key" type="button" data-digit="5">5</button>
                    <button class="key" type="button" data-digit="6">6</button>
                    <button class="key operator" type="button" data-operator="-" aria-label="Subtract">−</button>

                    <button class="key" type="button" data-digit="1">1</button>
                    <button class="key" type="button" data-digit="2">2</button>
                    <button class="key" type="button" data-digit="3">3</button>
                    <button class="key operator" type="button" data-operator="+" aria-label="Add">+</button>

                    <button class="key" type="button" data-digit="0">0</button>
                    <button class="key" type="button" data-action="decimal">.</button>
                    <button class="key equals" type="button" data-action="equals" style="grid-column: span 2">=</button>
                </div>
            </section>

            <section class="panel" id="interest-panel" role="tabpanel" aria-labelledby="interest-tab" hidden>
                <form id="interest-form" novalidate>
                    <div class="field">
                        <label for="principal">Principal amount (₹)</label>
                        <input id="principal" name="principal" type="number" min="0.01" step="0.01"
                               value="1000" inputmode="decimal" required>
                    </div>

                    <div class="field">
                        <span class="field-label" id="interest-type-label" style="display:block;margin-bottom:7px;color:#314f5d;font-size:.9rem;font-weight:600">Interest type</span>
                        <div class="rate-toggle" role="group" aria-labelledby="interest-type-label">
                            <button class="rate-option" type="button" data-rate-type="rupees" aria-pressed="true">Rupees (₹)</button>
                            <button class="rate-option" type="button" data-rate-type="percent" aria-pressed="false">Percentage (%)</button>
                        </div>
                        <label for="interest-rate" id="interest-amount-label">Interest (₹ per ₹100)</label>
                        <input id="interest-rate" name="interestRate" type="number" min="0" step="0.01"
                               value="20" inputmode="decimal" required>
                    </div>

                    <div class="field">
                        <label for="from-date">From date</label>
                        <input id="from-date" name="fromDate" type="date" required>
                    </div>
                    <div class="field">
                        <label for="to-date">To date</label>
                        <input id="to-date" name="toDate" type="date" required>
                    </div>

                    <button class="primary-button" type="submit">Calculate interest</button>
                    <div class="result" id="interest-result" aria-live="polite" hidden></div>
                </form>
            </section>
        </section>
    </div>
</main>

<footer>VIHAN Calculator · Calculate with confidence</footer>

<script>
    (function () {
        var appLogger = {
            info: function (message) {
                console.info("[VIHAN Calculator] " + message);
            },
            debug: function (message) {
                console.debug("[VIHAN Calculator] " + message);
            },
            warn: function (message) {
                console.warn("[VIHAN Calculator] " + message);
            },
            error: function (message) {
                console.error("[VIHAN Calculator] " + message);
            }
        };

        var tabs = document.querySelectorAll(".mode-tab");
        var panels = {
            "standard-tab": document.getElementById("standard-panel"),
            "interest-tab": document.getElementById("interest-panel")
        };

        tabs.forEach(function (tab) {
            tab.addEventListener("click", function () {
                tabs.forEach(function (item) {
                    item.setAttribute("aria-selected", item === tab ? "true" : "false");
                });
                Object.keys(panels).forEach(function (id) {
                    panels[id].hidden = id !== tab.id;
                });
                appLogger.debug("Switched to " + (tab.id === "standard-tab" ? "standard" : "interest") + " calculator.");
            });
        });

        var display = document.getElementById("calculator-display");
        var current = "0";
        var storedValue = null;
        var pendingOperator = null;
        var replaceCurrent = false;

        function showCurrent() {
            display.textContent = current;
        }

        function enterDigit(digit) {
            if (replaceCurrent || current === "0" || current === "Error") {
                current = digit;
                replaceCurrent = false;
            } else if (current.length < 16) {
                current += digit;
            }
            showCurrent();
        }

        function calculate(left, right, operator) {
            if (operator === "+") return left + right;
            if (operator === "-") return left - right;
            if (operator === "*") return left * right;
            if (operator === "/") return right === 0 ? null : left / right;
            return right;
        }

        function formatNumber(value) {
            return String(Number(value.toPrecision(12)));
        }

        function chooseOperator(operator) {
            var value = Number(current);
            if (pendingOperator && !replaceCurrent) {
                var result = calculate(storedValue, value, pendingOperator);
                if (result === null || !Number.isFinite(result)) {
                    appLogger.error("Standard calculation failed because the result is undefined or not finite.");
                    current = "Error";
                    storedValue = null;
                    pendingOperator = null;
                    showCurrent();
                    return;
                }
                current = formatNumber(result);
                showCurrent();
            }
            storedValue = Number(current);
            pendingOperator = operator;
            replaceCurrent = true;
        }

        document.querySelector(".keypad").addEventListener("click", function (event) {
            var button = event.target.closest("button");
            if (!button) return;

            if (button.dataset.digit !== undefined) {
                enterDigit(button.dataset.digit);
            } else if (button.dataset.operator) {
                chooseOperator(button.dataset.operator);
            } else if (button.dataset.action === "clear") {
                current = "0";
                storedValue = null;
                pendingOperator = null;
                replaceCurrent = false;
                showCurrent();
            } else if (button.dataset.action === "sign") {
                if (current !== "0" && current !== "Error") {
                    current = current.charAt(0) === "-" ? current.slice(1) : "-" + current;
                    showCurrent();
                }
            } else if (button.dataset.action === "decimal") {
                if (replaceCurrent || current === "Error") {
                    current = "0.";
                    replaceCurrent = false;
                } else if (!current.includes(".")) {
                    current += ".";
                }
                showCurrent();
            } else if (button.dataset.action === "percent") {
                current = formatNumber(Number(current) / 100);
                showCurrent();
            } else if (button.dataset.action === "equals" && pendingOperator) {
                var result = calculate(storedValue, Number(current), pendingOperator);
                current = result === null || !Number.isFinite(result) ? "Error" : formatNumber(result);
                if (current === "Error") {
                    appLogger.error("Standard calculation failed because the result is undefined or not finite.");
                } else {
                    appLogger.info("Standard calculation completed.");
                }
                storedValue = null;
                pendingOperator = null;
                replaceCurrent = true;
                showCurrent();
            }
        });

        document.addEventListener("keydown", function (event) {
            if (panels["interest-tab"].hidden === false) return;
            if (/^[0-9]$/.test(event.key)) enterDigit(event.key);
            else if (["+", "-", "*", "/"].includes(event.key)) chooseOperator(event.key);
            else if (event.key === "Enter" || event.key === "=") {
                event.preventDefault();
                document.querySelector('[data-action="equals"]').click();
            } else if (event.key === "Backspace") {
                if (replaceCurrent || current === "Error") current = "0";
                else current = current.length > 1 ? current.slice(0, -1) : "0";
                showCurrent();
            } else if (event.key === "Escape") {
                document.querySelector('[data-action="clear"]').click();
            } else if (event.key === ".") {
                document.querySelector('[data-action="decimal"]').click();
            }
        });

        var rateType = "rupees";
        var rateLabel = document.getElementById("interest-amount-label");
        var rateInput = document.getElementById("interest-rate");

        document.querySelectorAll("[data-rate-type]").forEach(function (button) {
            button.addEventListener("click", function () {
                rateType = button.dataset.rateType;
                document.querySelectorAll("[data-rate-type]").forEach(function (option) {
                    option.setAttribute("aria-pressed", option === button ? "true" : "false");
                });
                if (rateType === "percent") {
                    rateLabel.textContent = "Interest (% per year)";
                } else {
                    rateLabel.textContent = "Interest (₹ per ₹100)";
                }
            });
        });

        function localDateInUtc(dateValue) {
            var parts = dateValue.split("-").map(Number);
            return Date.UTC(parts[0], parts[1] - 1, parts[2]);
        }

        function formatRupees(amount) {
            return new Intl.NumberFormat("en-IN", {
                style: "currency",
                currency: "INR",
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            }).format(amount);
        }

        document.getElementById("interest-form").addEventListener("submit", function (event) {
            event.preventDefault();
            var resultBox = document.getElementById("interest-result");
            var principal = Number(document.getElementById("principal").value);
            var interestRate = Number(rateInput.value);
            var fromDate = document.getElementById("from-date").value;
            var toDate = document.getElementById("to-date").value;

            resultBox.hidden = false;
            resultBox.classList.remove("result-error");
            if (!Number.isFinite(principal) || principal <= 0 ||
                    !Number.isFinite(interestRate) || interestRate < 0 ||
                    !fromDate || !toDate) {
                appLogger.warn("Interest calculation rejected because required values are missing or invalid.");
                resultBox.textContent = "Enter a principal, a non-negative interest value, and both dates.";
                resultBox.classList.add("result-error");
                return;
            }

            var days = (localDateInUtc(toDate) - localDateInUtc(fromDate)) / 86400000;
            if (days < 0) {
                appLogger.warn("Interest calculation rejected because the date range is reversed.");
                resultBox.textContent = "The to date must be the same as or later than the from date.";
                resultBox.classList.add("result-error");
                return;
            }

            var interest = rateType === "percent"
                ? principal * interestRate / 100 * days / 360
                : principal * interestRate / 100 * days / 30;
            var total = principal + interest;
            appLogger.info("Interest calculation completed.");
            resultBox.innerHTML = "<strong>Interest:</strong> " + formatRupees(interest) +
                "<br><strong>Total amount:</strong> " + formatRupees(total);
        });

        var customerStorageKey = "vihanCalculatorCustomersV1";
        var customerForm = document.getElementById("customer-form");
        var customerList = document.getElementById("customer-list");
        var customerEmpty = document.getElementById("customer-empty");
        var customerCount = document.getElementById("customer-count");
        var customerSubmit = document.getElementById("customer-submit");
        var bookMessage = document.getElementById("book-message");
        var customers = [];

        function showBookMessage(message, isError) {
            bookMessage.textContent = message;
            bookMessage.hidden = !message;
            bookMessage.classList.toggle("book-message-success", !isError);
        }

        function renderCustomers() {
            customerList.textContent = "";
            customerCount.textContent = customers.length + (customers.length === 1 ? " customer" : " customers");
            customerEmpty.hidden = customers.length > 0;
            if (customers.length === 0) {
                customerList.appendChild(customerEmpty);
                return;
            }

            customers.forEach(function (customer) {
                var card = document.createElement("article");
                card.className = "customer-card";

                var header = document.createElement("div");
                header.className = "customer-card-header";

                var name = document.createElement("h3");
                name.textContent = customer.name;
                header.appendChild(name);

                var removeButton = document.createElement("button");
                removeButton.className = "customer-remove";
                removeButton.type = "button";
                removeButton.textContent = "Remove";
                removeButton.setAttribute("aria-label", "Remove " + customer.name);
                removeButton.dataset.customerId = customer.id;
                header.appendChild(removeButton);
                card.appendChild(header);

                if (customer.phone) {
                    var phone = document.createElement("p");
                    phone.className = "customer-phone";
                    phone.textContent = customer.phone;
                    card.appendChild(phone);
                }

                if (customer.notes) {
                    var notes = document.createElement("p");
                    notes.className = "customer-notes";
                    notes.textContent = customer.notes;
                    card.appendChild(notes);
                }

                customerList.appendChild(card);
            });
        }

        function storeCustomers(updatedCustomers) {
            try {
                window.localStorage.setItem(customerStorageKey, JSON.stringify(updatedCustomers));
                return true;
            } catch (error) {
                appLogger.error("Unable to save customer records in browser storage.");
                showBookMessage("Could not save this customer. Check browser storage availability.", true);
                return false;
            }
        }

        try {
            var storedCustomers = window.localStorage.getItem(customerStorageKey);
            if (storedCustomers) {
                var parsedCustomers = JSON.parse(storedCustomers);
                if (!Array.isArray(parsedCustomers)) {
                    throw new Error("Stored customer records are not a list.");
                }
                customers = parsedCustomers.map(function (customer) {
                    if (!customer || typeof customer.id !== "string" || typeof customer.name !== "string") {
                        throw new Error("A stored customer record is invalid.");
                    }
                    return {
                        id: customer.id,
                        name: customer.name,
                        phone: typeof customer.phone === "string" ? customer.phone : "",
                        notes: typeof customer.notes === "string" ? customer.notes : ""
                    };
                });
            }
            renderCustomers();
        } catch (error) {
            appLogger.error("Unable to load customer records from browser storage.");
            showBookMessage("Could not load saved customers. Browser storage may be unavailable or corrupted.", true);
            customerSubmit.disabled = true;
        }

        customerForm.addEventListener("submit", function (event) {
            event.preventDefault();
            var name = document.getElementById("customer-name").value.trim();
            if (!name) {
                showBookMessage("Enter a customer name.", true);
                return;
            }

            var customer = {
                id: Date.now().toString() + "-" + Math.random().toString(36).slice(2, 8),
                name: name,
                phone: document.getElementById("customer-phone").value.trim(),
                notes: document.getElementById("customer-notes").value.trim()
            };
            var updatedCustomers = customers.concat([customer]);
            if (storeCustomers(updatedCustomers)) {
                customers = updatedCustomers;
                renderCustomers();
                customerForm.reset();
                showBookMessage("Customer saved in this browser.", false);
                appLogger.info("Customer record saved.");
            }
        });

        customerList.addEventListener("click", function (event) {
            var button = event.target.closest("button[data-customer-id]");
            if (!button) return;

            var customer = customers.find(function (record) {
                return record.id === button.dataset.customerId;
            });
            if (!customer || !window.confirm("Remove this customer from the Katha Book?")) return;

            var updatedCustomers = customers.filter(function (record) {
                return record.id !== customer.id;
            });
            if (storeCustomers(updatedCustomers)) {
                customers = updatedCustomers;
                renderCustomers();
                showBookMessage("Customer removed.", false);
                appLogger.info("Customer record removed.");
            }
        });
    }());
</script>
</body>
</html>
