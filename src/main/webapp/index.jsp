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
        position: relative;
        padding: 18px 20px;
        color: white;
        background: var(--blue-dark);
        text-align: center;
    }

    .site-header-tools {
        position: absolute;
        top: 50%;
        right: 20px;
        transform: translateY(-50%);
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .site-datetime {
        color: #dbe8eb;
        font-size: .82rem;
        white-space: nowrap;
    }

    .header-lock-button {
        padding: 6px 10px;
        border: 1px solid #ffffff66;
        border-radius: 7px;
        color: white;
        background: transparent;
        font: inherit;
        font-size: .78rem;
        cursor: pointer;
    }

    .header-lock-button:hover { background: #ffffff1a; }

    .pin-gate {
        position: fixed;
        inset: 0;
        z-index: 10000;
        display: grid;
        place-items: center;
        padding: 24px;
        background: #102b38ed;
    }

    .pin-gate[hidden] { display: none; }

    .pin-card {
        width: min(100%, 390px);
        padding: 26px;
        border-radius: 16px;
        background: white;
        box-shadow: 0 18px 55px #0005;
    }

    .pin-card h2 {
        margin: 0 0 8px;
        color: var(--blue-dark);
    }

    .pin-card p {
        color: var(--muted);
        font-size: .9rem;
        line-height: 1.5;
    }

    .pin-card label {
        display: block;
        margin: 14px 0 6px;
        color: #314f5d;
        font-size: .84rem;
        font-weight: 700;
    }

    .pin-card input {
        width: 100%;
        min-height: 46px;
        padding: 10px 12px;
        border: 1px solid #cbdce0;
        border-radius: 8px;
        font: inherit;
        font-size: 1.1rem;
        letter-spacing: .3em;
        text-align: center;
    }

    .pin-card button[type="submit"] {
        width: 100%;
        min-height: 46px;
        margin-top: 16px;
        border: 0;
        border-radius: 8px;
        color: white;
        background: var(--blue);
        font: inherit;
        font-weight: 700;
        cursor: pointer;
    }

    .pin-message {
        margin: 10px 0 0;
        color: #a12e2e;
        font-size: .84rem;
    }

    .site-header h1 {
        margin: 0;
        font-size: 1.25rem;
        font-weight: 600;
        letter-spacing: .02em;
    }

    main {
        display: flex;
        width: min(100% - 48px, 1380px);
        margin: 30px auto;
        flex: 1;
        align-items: center;
    }

    .workspace {
        display: grid;
        width: 100%;
        grid-template-columns: minmax(0, 1.3fr) minmax(380px, .8fr);
        align-items: center;
        gap: clamp(24px, 3vw, 46px);
    }

    .welcome {
        max-width: none;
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

    .account-totals {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 10px;
        margin-top: 14px;
    }

    .account-total {
        min-width: 0;
        padding: 12px;
        border: 1px solid #d8e6e9;
        border-radius: 10px;
        background: #f8fbfc;
    }

    .account-total.receivable {
        border-color: #9bd5bb;
        background: #edfaf2;
    }

    .account-total.payable {
        border-color: #efc09f;
        background: #fff5ee;
    }

    .account-total span {
        display: block;
        color: #405f6b;
        font-size: .76rem;
        font-weight: 700;
    }

    .account-total strong {
        display: block;
        margin-top: 6px;
        overflow-wrap: anywhere;
        color: #17653f;
        font-size: 1.2rem;
        font-weight: 800;
    }

    .account-total.payable strong { color: #a54720; }

    .katha-form {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        align-items: end;
        gap: 12px;
    }

    .account-create {
        margin: 14px 0 4px;
        border: 1px solid #d5e5e8;
        border-radius: 10px;
        background: #f8fbfc;
    }

    .account-create > summary {
        padding: 12px 14px;
        color: #234a5d;
        font-size: .88rem;
        font-weight: 700;
        cursor: pointer;
    }

    .account-create[open] { padding: 0 12px 12px; }
    .account-create[open] > summary { padding-right: 2px; padding-left: 2px; }

    .katha-form .katha-field:nth-child(4),
    .katha-form .katha-submit { grid-column: 1 / -1; }

    .katha-field label {
        display: block;
        margin-bottom: 6px;
        color: #314f5d;
        font-size: .84rem;
        font-weight: 600;
    }

    .katha-field input,
    .katha-field textarea,
    .katha-field select {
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
    .katha-field textarea:focus,
    .katha-field select:focus {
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
        gap: 9px;
        margin-top: 16px;
    }

    .account-picker { margin-top: 14px; }

    .customer-empty {
        padding: 15px 12px;
        border: 1px dashed #cbdce0;
        border-radius: 9px;
        color: #71858e;
        font-size: .85rem;
        text-align: center;
    }

    .customer-card {
        min-width: 0;
        border: 1px solid #d8e6e9;
        border-radius: 10px;
        background: #f8fbfc;
    }

    .customer-card-header {
        display: flex;
        align-items: center;
        justify-content: flex-start;
        gap: 10px;
        padding: 12px;
        list-style: none;
        cursor: pointer;
    }

    .customer-card-header::-webkit-details-marker { display: none; }
    .customer-card-header::before {
        flex: 0 0 auto;
        color: #597985;
        content: "＋";
        font-size: .88rem;
        font-weight: 700;
    }
    .customer-card[open] .customer-card-header::before { content: "−"; }
    .customer-card-header .account-identity { flex: 1 1 auto; }
    .customer-card-header .account-balance {
        flex: 0 1 auto;
        margin: 0 0 0 auto;
        text-align: right;
    }

    .customer-card-content {
        padding: 0 12px 12px;
    }

    .customer-card h3 {
        min-width: 0;
        margin: 0;
        overflow-wrap: anywhere;
        color: #234a5d;
        font-size: .9rem;
    }

    .account-type {
        display: inline-block;
        margin-top: 5px;
        padding: 3px 7px;
        border-radius: 999px;
        color: #355565;
        background: #e3eff1;
        font-size: .68rem;
        font-weight: 700;
    }

    .account-balance {
        margin: 10px 0;
        color: #234a5d;
        font-size: .84rem;
    }

    .account-balance strong { font-size: .95rem; }
    .account-balance.credit { color: #26734d; }

    .account-entry-form {
        display: grid;
        grid-template-columns: repeat(4, minmax(0, 1fr));
        align-items: end;
        gap: 7px;
        padding-top: 10px;
        border-top: 1px solid #e4edef;
    }

    .account-entry-form select,
    .account-entry-form input {
        width: 100%;
        min-width: 0;
        min-height: 36px;
        padding: 6px 8px;
        border: 1px solid #cbdce0;
        border-radius: 7px;
        color: var(--ink);
        background: white;
        font: inherit;
        font-size: .78rem;
    }

    .account-entry-form label {
        display: block;
        margin-bottom: 5px;
        color: #526c77;
        font-size: .72rem;
        font-weight: 600;
    }

    .account-entry-form .entry-field {
        min-width: 0;
    }

    .account-entry-form .entry-description {
        grid-column: span 2;
    }

    .account-entry-form .entry-note {
        grid-column: 1 / -1;
    }

    .account-entry-form button {
        grid-column: 1 / -1;
        min-height: 36px;
        border: 0;
        border-radius: 7px;
        color: white;
        background: var(--blue);
        font: inherit;
        font-size: .78rem;
        font-weight: 700;
        cursor: pointer;
    }

    .account-ledger {
        display: grid;
        max-height: 170px;
        gap: 6px;
        margin: 9px 0 0;
        overflow-y: auto;
        list-style: none;
        padding: 0;
    }

    .ledger-row {
        padding: 7px 8px;
        border-radius: 7px;
        background: white;
        font-size: .73rem;
    }

    .ledger-row-top,
    .ledger-row-bottom {
        display: flex;
        justify-content: space-between;
        gap: 8px;
    }

    .ledger-row-top { color: #355565; }
    .ledger-row-bottom { margin-top: 4px; color: #71858e; }
    .ledger-row-top span,
    .ledger-row-bottom span { overflow-wrap: anywhere; }

    .invoice-list {
        display: grid;
        gap: 8px;
        margin: 12px 0;
    }

    .invoice-card {
        padding: 10px;
        border: 1px solid #d5e5e8;
        border-radius: 9px;
        background: #edf6f7;
    }

    .invoice-heading,
    .invoice-summary {
        display: flex;
        align-items: flex-start;
        justify-content: space-between;
        gap: 8px;
    }

    .invoice-heading strong { color: #234a5d; font-size: .78rem; }
    .invoice-heading time { color: #71858e; font-size: .72rem; }
    .invoice-description { margin: 6px 0; color: #355565; font-size: .78rem; overflow-wrap: anywhere; }
    .invoice-summary { color: #526c77; font-size: .74rem; }

    .invoice-balance {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 7px;
        margin-top: 9px;
    }

    .invoice-balance-item {
        padding: 8px;
        border-radius: 7px;
        background: white;
    }

    .invoice-balance-item span {
        display: block;
        color: #71858e;
        font-size: .68rem;
    }

    .invoice-balance-item strong {
        display: block;
        margin-top: 4px;
        color: #234a5d;
        font-size: .76rem;
        overflow-wrap: anywhere;
    }

    .invoice-balance-form {
        display: flex;
        align-items: end;
        gap: 7px;
        margin-top: 8px;
    }

    .invoice-balance-form label {
        display: block;
        margin-bottom: 4px;
        color: #526c77;
        font-size: .7rem;
        font-weight: 600;
    }

    .invoice-balance-form input {
        min-height: 34px;
        padding: 5px 7px;
        border: 1px solid #cbdce0;
        border-radius: 7px;
        font: inherit;
        font-size: .76rem;
    }

    .invoice-balance-form button {
        min-height: 34px;
        padding: 0 9px;
        border: 0;
        border-radius: 7px;
        color: white;
        background: var(--blue);
        font: inherit;
        font-size: .74rem;
        font-weight: 700;
        cursor: pointer;
    }

    .invoice-print-button {
        width: 100%;
        min-height: 34px;
        margin-top: 8px;
        border: 1px solid #bfd4da;
        border-radius: 7px;
        color: var(--blue);
        background: white;
        font: inherit;
        font-size: .76rem;
        font-weight: 700;
        cursor: pointer;
    }

    #invoice-print-sheet { display: none; }

    @media print {
        body > *:not(#invoice-print-sheet) { display: none !important; }
        #invoice-print-sheet {
            display: block !important;
            max-width: 800px;
            margin: 0 auto;
            padding: 32px;
            color: #111;
            background: white;
            font: 12pt Arial, Helvetica, sans-serif;
        }

        #invoice-print-sheet h1 {
            margin: 0 0 4px;
            color: #17364a;
            font-size: 24pt;
        }
        #invoice-print-sheet > p:first-of-type {
            margin: 0 0 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid #17364a;
            color: #526c77;
            font-size: 10pt;
            font-weight: 700;
            letter-spacing: .12em;
        }
        #invoice-print-sheet h2 { margin: 24px 0 8px; color: #17364a; font-size: 14pt; }
        #invoice-print-sheet p { margin: 5px 0; }
        #invoice-print-sheet table { width: 100%; margin-top: 10px; border-collapse: collapse; }
        #invoice-print-sheet th,
        #invoice-print-sheet td { padding: 9px; border: 1px solid #cbd4d8; text-align: left; }
        #invoice-print-sheet th { color: #17364a; background: #edf4f5; }
        #invoice-print-sheet .print-total { margin-top: 18px; text-align: right; }
        #invoice-print-sheet .print-total p { margin: 7px 0; }
        #invoice-print-sheet .print-grand-total {
            padding-top: 10px;
            border-top: 2px solid #17364a;
            color: #17364a;
            font-size: 14pt;
            font-weight: 700;
        }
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
        .account-entry-form { grid-template-columns: repeat(2, minmax(0, 1fr)); }
        .account-entry-form .entry-description { grid-column: 1 / -1; }
    }

    @media (max-width: 420px) {
        main { width: min(100% - 24px, 430px); margin: 22px auto; }
        .welcome h2 { font-size: 1.8rem; }
    }

    @media (max-width: 600px) {
        .site-header-tools {
            position: static;
            justify-content: center;
            margin-top: 8px;
            transform: none;
        }
    }
</style>
</head>
<body>
<header class="site-header">
    <h1>VIHAN Calculator</h1>
    <div class="site-header-tools">
        <time class="site-datetime" id="site-datetime"></time>
        <button class="header-lock-button" id="lock-button" type="button" hidden>Lock</button>
    </div>
</header>

<div class="pin-gate" id="pin-gate" role="dialog" aria-modal="true" aria-labelledby="pin-title">
    <div class="pin-card">
        <h2 id="pin-title">Set a 4-digit PIN</h2>
        <p id="pin-description">Create a PIN to lock this browser view.</p>
        <form id="pin-form" novalidate>
            <label id="pin-label" for="pin-input">New PIN</label>
            <input id="pin-input" name="pin" type="password" inputmode="numeric"
                   autocomplete="one-time-code" maxlength="4" pattern="[0-9]{4}" required>
            <div id="pin-confirm-field">
                <label for="pin-confirm">Confirm PIN</label>
                <input id="pin-confirm" name="pinConfirm" type="password" inputmode="numeric"
                       autocomplete="one-time-code" maxlength="4" pattern="[0-9]{4}">
            </div>
            <p class="pin-message" id="pin-message" role="alert" hidden></p>
            <button type="submit" id="pin-submit">Save PIN</button>
        </form>
    </div>
</div>

<main id="app-main" inert>
    <div class="workspace">
        <section class="welcome" aria-labelledby="welcome-title">
            <div class="katha-book">
                <div class="book-heading">
                    <div>
                        <span class="eyebrow">CUSTOMER &amp; VENDOR ACCOUNTS</span>
                        <h2 id="welcome-title">Katha Book</h2>
                    </div>
                        <span class="book-count" id="customer-count" aria-live="polite">0 accounts</span>
                </div>
                <p class="welcome-copy">Track what customers owe you and what you owe vendors.</p>
                <section class="account-totals" aria-label="Outstanding account totals">
                    <div class="account-total receivable">
                        <span>To receive from customers</span>
                        <strong id="dashboard-receivable">₹0.00</strong>
                    </div>
                    <div class="account-total payable">
                        <span>To pay vendors</span>
                        <strong id="dashboard-payable">₹0.00</strong>
                    </div>
                </section>

                <details class="account-create">
                    <summary>Add a customer or vendor</summary>
                    <form class="katha-form" id="customer-form">
                        <div class="katha-field">
                            <label for="account-type">Account type</label>
                            <select id="account-type" name="accountType">
                                <option value="customer">Customer — owes me</option>
                                <option value="vendor">Vendor — I owe them</option>
                            </select>
                        </div>
                    <div class="katha-field">
                            <label for="customer-name">Name</label>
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
                    <button class="katha-submit" id="customer-submit" type="submit">Add account</button>
                    </form>
                </details>

                <p class="storage-note">Default simple interest is ₹2 per ₹100 for each 30-day period on unpaid principal. Payments cover accrued interest first, then reduce principal.</p>
                <p class="storage-note">Create an invoice with an initial payment, record later payments by date, and print or save invoices as PDF.</p>
                <p class="storage-note">Saved in this browser on this device only. Records are not encrypted, backed up, or shared; clearing browser site data removes them.</p>
                <p class="book-message" id="book-message" role="alert" hidden></p>
                <div class="katha-field account-picker" id="account-picker" hidden>
                    <label for="account-search">Search customer or vendor</label>
                    <input id="account-search" type="search" autocomplete="off"
                           placeholder="Type a name to filter accounts">
                    <label for="account-select">Select customer or vendor</label>
                    <select id="account-select" aria-label="Select customer or vendor"></select>
                </div>
                <div class="customer-list" id="customer-list" aria-label="Saved customers" aria-live="polite">
                    <p class="customer-empty" id="customer-empty">No accounts saved yet.</p>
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

<section id="invoice-print-sheet" aria-label="Printable invoice" hidden></section>

<footer id="app-footer" inert>VIHAN Calculator · Calculate with confidence</footer>

<script>
    (function () {
        var dateTimeDisplay = document.getElementById("site-datetime");

        function updateDateTime() {
            var now = new Date();
            dateTimeDisplay.dateTime = now.toISOString();
            dateTimeDisplay.textContent = new Intl.DateTimeFormat("en-IN", {
                dateStyle: "medium",
                timeStyle: "short"
            }).format(now);
        }

        updateDateTime();
        window.setInterval(updateDateTime, 60000);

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

        var pinStorageKey = "vihanCalculatorPinVerifierV1";
        var pinGate = document.getElementById("pin-gate");
        var pinForm = document.getElementById("pin-form");
        var pinInput = document.getElementById("pin-input");
        var pinConfirm = document.getElementById("pin-confirm");
        var pinConfirmField = document.getElementById("pin-confirm-field");
        var pinTitle = document.getElementById("pin-title");
        var pinDescription = document.getElementById("pin-description");
        var pinLabel = document.getElementById("pin-label");
        var pinMessage = document.getElementById("pin-message");
        var pinSubmit = document.getElementById("pin-submit");
        var lockButton = document.getElementById("lock-button");
        var appMain = document.getElementById("app-main");
        var appFooter = document.getElementById("app-footer");
        var pinRecord = null;
        var pinSetupMode = false;

        function showPinMessage(message) {
            pinMessage.textContent = message;
            pinMessage.hidden = !message;
        }

        function setPinMode(setupMode) {
            pinSetupMode = setupMode;
            pinTitle.textContent = setupMode ? "Set a 4-digit PIN" : "Enter your PIN";
            pinDescription.textContent = setupMode
                ? "Create a PIN to lock this browser view. It does not encrypt saved data."
                : "Enter your 4-digit PIN. Saved records remain in this browser and are not encrypted.";
            pinLabel.textContent = setupMode ? "New PIN" : "4-digit PIN";
            pinConfirmField.hidden = !setupMode;
            pinConfirm.required = setupMode;
            pinSubmit.textContent = setupMode ? "Save PIN" : "Unlock";
            pinInput.value = "";
            pinConfirm.value = "";
            showPinMessage("");
            pinGate.hidden = false;
            lockButton.hidden = true;
            appMain.inert = true;
            appFooter.inert = true;
            pinInput.focus();
        }

        function derivePinVerifier(pin, saltHex) {
            var salt = new Uint8Array(saltHex.match(/.{2}/g).map(function (byte) {
                return parseInt(byte, 16);
            }));
            return window.crypto.subtle.importKey(
                "raw",
                new TextEncoder().encode(pin),
                "PBKDF2",
                false,
                ["deriveBits"]
            ).then(function (key) {
                return window.crypto.subtle.deriveBits({
                    name: "PBKDF2",
                    salt: salt,
                    iterations: 120000,
                    hash: "SHA-256"
                }, key, 256);
            }).then(function (bits) {
                return Array.from(new Uint8Array(bits)).map(function (byte) {
                    return byte.toString(16).padStart(2, "0");
                }).join("");
            });
        }

        try {
            var savedPin = window.localStorage.getItem(pinStorageKey);
            if (savedPin !== null) {
                var parsedPin = JSON.parse(savedPin);
                if (!parsedPin || !/^[a-f0-9]{32}$/.test(parsedPin.salt) ||
                        !/^[a-f0-9]{64}$/.test(parsedPin.verifier)) {
                    throw new Error("Stored PIN verification data is invalid.");
                }
                pinRecord = parsedPin;
            }
            if (!window.crypto || !window.crypto.subtle || typeof TextEncoder === "undefined") {
                throw new Error("Secure browser cryptography is unavailable.");
            }
            lockButton.hidden = !pinRecord;
            setPinMode(!pinRecord);
        } catch (error) {
            appLogger.error("Unable to initialize the browser PIN lock.");
            setPinMode(!pinRecord);
            pinInput.disabled = true;
            pinConfirm.disabled = true;
            pinSubmit.disabled = true;
            showPinMessage("PIN setup or verification is unavailable. Check browser storage and use localhost or HTTPS.");
        }

        pinForm.addEventListener("submit", function (event) {
            event.preventDefault();
            var pin = pinInput.value;
            if (!/^\d{4}$/.test(pin)) {
                showPinMessage("Enter exactly 4 digits.");
                return;
            }
            if (pinSetupMode && pinConfirm.value !== pin) {
                showPinMessage("The PIN entries do not match.");
                pinConfirm.focus();
                return;
            }

            pinSubmit.disabled = true;
            var saltHex;
            if (pinSetupMode) {
                var salt = new Uint8Array(16);
                window.crypto.getRandomValues(salt);
                saltHex = Array.from(salt).map(function (byte) {
                    return byte.toString(16).padStart(2, "0");
                }).join("");
            } else {
                saltHex = pinRecord.salt;
            }

            derivePinVerifier(pin, saltHex).then(function (verifier) {
                if (pinSetupMode) {
                    var newRecord = { salt: saltHex, verifier: verifier };
                    window.localStorage.setItem(pinStorageKey, JSON.stringify(newRecord));
                    pinRecord = newRecord;
                    lockButton.hidden = false;
                    appLogger.info("Browser PIN lock configured.");
                } else if (verifier !== pinRecord.verifier) {
                    showPinMessage("Incorrect PIN. Try again.");
                    pinInput.value = "";
                    pinInput.focus();
                    return;
                }
                pinGate.hidden = true;
                appMain.inert = false;
                appFooter.inert = false;
                lockButton.hidden = false;
                pinInput.value = "";
                pinConfirm.value = "";
            }).catch(function (error) {
                appLogger.error("PIN verification or saving failed.");
                showPinMessage("Could not verify or save the PIN. Check browser storage and try again.");
            }).finally(function () {
                pinSubmit.disabled = false;
            });
        });

        lockButton.addEventListener("click", function () {
            if (pinRecord) setPinMode(false);
        });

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
            var target = event.target;
            var calculatorTarget = target && target.closest &&
                target.closest(".calculator-column");
            if (!calculatorTarget && target !== document.body && target !== document.documentElement) {
                return;
            }
            function isEditableField(element) {
                return element && (
                    element.matches("input, textarea, select") ||
                    element.isContentEditable);
            }
            if (isEditableField(event.target) || isEditableField(document.activeElement)) {
                return;
            }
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

        var accountStorageKey = "vihanKathaAccountsV4";
        var previousAccountStorageKey = "vihanKathaAccountsV3";
        var olderAccountStorageKey = "vihanKathaAccountsV2";
        var legacyCustomerStorageKey = "vihanCalculatorCustomersV1";
        var customerForm = document.getElementById("customer-form");
        var customerList = document.getElementById("customer-list");
        var customerEmpty = document.getElementById("customer-empty");
        var accountPicker = document.getElementById("account-picker");
        var accountSearch = document.getElementById("account-search");
        var accountSelect = document.getElementById("account-select");
        var customerCount = document.getElementById("customer-count");
        var customerSubmit = document.getElementById("customer-submit");
        var bookMessage = document.getElementById("book-message");
        var invoicePrintSheet = document.getElementById("invoice-print-sheet");
        var accounts = [];
        var selectedAccountId = "";

        function showBookMessage(message, isError) {
            bookMessage.textContent = message;
            bookMessage.hidden = !message;
            bookMessage.classList.toggle("book-message-success", !isError);
        }

        function storeAccounts(updatedAccounts) {
            try {
                window.localStorage.setItem(accountStorageKey, JSON.stringify(updatedAccounts));
                return true;
            } catch (error) {
                appLogger.error("Unable to save Katha Book records in browser storage.");
                showBookMessage("Could not save this account or entry. Check browser storage availability.", true);
                return false;
            }
        }

        function normalizeAccount(account) {
            if (!account || typeof account.id !== "string" || typeof account.name !== "string") {
                throw new Error("A stored account is invalid.");
            }
            var type = account.type || "customer";
            if (type !== "customer" && type !== "vendor") {
                throw new Error("A stored account type is invalid.");
            }
            var transactions = account.transactions === undefined ? [] : account.transactions;
            var invoices = account.invoices === undefined ? [] : account.invoices;
            if (!Array.isArray(transactions)) {
                throw new Error("Stored account entries are invalid.");
            }
            if (!Array.isArray(invoices)) {
                throw new Error("Stored invoices are invalid.");
            }
            return {
                id: account.id,
                type: type,
                name: account.name,
                phone: typeof account.phone === "string" ? account.phone : "",
                notes: typeof account.notes === "string" ? account.notes : "",
                invoices: invoices.map(function (invoice) {
                    if (!invoice || typeof invoice.id !== "string" ||
                            typeof invoice.number !== "string" ||
                            typeof invoice.description !== "string" ||
                            !Number.isFinite(Number(invoice.amount)) || Number(invoice.amount) <= 0 ||
                            !Number.isFinite(Number(invoice.interestRate === undefined ? 2 : invoice.interestRate)) ||
                            Number(invoice.interestRate === undefined ? 2 : invoice.interestRate) < 0 ||
                            !/^\d{4}-\d{2}-\d{2}$/.test(invoice.date)) {
                        throw new Error("A stored invoice is invalid.");
                    }
                    return {
                        id: invoice.id,
                        number: invoice.number,
                        description: invoice.description,
                        amount: Number(invoice.amount),
                        date: invoice.date,
                        interestRate: Number(invoice.interestRate === undefined ? 2 : invoice.interestRate)
                    };
                }),
                transactions: transactions.map(function (transaction) {
                    if (!transaction || typeof transaction.id !== "string" ||
                            (transaction.kind !== "charge" && transaction.kind !== "payment") ||
                            !Number.isFinite(Number(transaction.amount)) || Number(transaction.amount) <= 0 ||
                            !/^\d{4}-\d{2}-\d{2}$/.test(transaction.date)) {
                        throw new Error("A stored ledger entry is invalid.");
                    }
                    return {
                        id: transaction.id,
                        kind: transaction.kind,
                        amount: Number(transaction.amount),
                        date: transaction.date,
                        note: typeof transaction.note === "string" ? transaction.note : "",
                        invoiceId: typeof transaction.invoiceId === "string" ? transaction.invoiceId : ""
                    };
                })
            };
        }

        function getInvoicePayments(account, invoiceId) {
            return account.transactions.filter(function (transaction) {
                return transaction.kind === "payment" && transaction.invoiceId === invoiceId;
            }).sort(function (left, right) {
                return left.date.localeCompare(right.date) || left.id.localeCompare(right.id);
            });
        }

        function getInvoiceSettlementState(account, invoice, throughDate) {
            if (throughDate < invoice.date) {
                return {
                    principal: invoice.amount,
                    interest: 0,
                    accruedInterest: 0,
                    credit: 0,
                    totalDue: invoice.amount
                };
            }

            var principalCents = Math.round(invoice.amount * 100);
            var interestCents = 0;
            var accruedInterestCents = 0;
            var creditCents = 0;
            var cursorDate = invoice.date;
            var payments = getInvoicePayments(account, invoice.id);

            for (var index = 0; index < payments.length; index += 1) {
                var payment = payments[index];
                if (payment.date < invoice.date) continue;
                if (payment.date > throughDate) break;

                var elapsedDays = (localDateInUtc(payment.date) - localDateInUtc(cursorDate)) / 86400000;
                if (principalCents > 0 && elapsedDays > 0) {
                    var accruedForPeriod = Math.round(principalCents * invoice.interestRate / 100 * elapsedDays / 30);
                    accruedInterestCents += accruedForPeriod;
                    interestCents += accruedForPeriod;
                }
                cursorDate = payment.date;

                var remainingPaymentCents = Math.round(payment.amount * 100);
                var interestPaidCents = Math.min(interestCents, remainingPaymentCents);
                interestCents -= interestPaidCents;
                remainingPaymentCents -= interestPaidCents;

                var principalPaidCents = Math.min(principalCents, remainingPaymentCents);
                principalCents -= principalPaidCents;
                remainingPaymentCents -= principalPaidCents;
                creditCents += remainingPaymentCents;
            }

            var remainingDays = (localDateInUtc(throughDate) - localDateInUtc(cursorDate)) / 86400000;
            if (principalCents > 0 && remainingDays > 0) {
                var accruedToDate = Math.round(principalCents * invoice.interestRate / 100 * remainingDays / 30);
                accruedInterestCents += accruedToDate;
                interestCents += accruedToDate;
            }

            return {
                principal: principalCents / 100,
                interest: interestCents / 100,
                accruedInterest: accruedInterestCents / 100,
                credit: creditCents / 100,
                totalDue: (principalCents + interestCents - creditCents) / 100
            };
        }

        function localToday() {
            var today = new Date();
            return today.getFullYear() + "-" + String(today.getMonth() + 1).padStart(2, "0") +
                "-" + String(today.getDate()).padStart(2, "0");
        }

        function getAccountHistory(account, throughDate) {
            var balanceInCents = 0;
            return account.transactions.filter(function (transaction) {
                return !throughDate || transaction.date <= throughDate;
            }).slice().sort(function (left, right) {
                return left.date.localeCompare(right.date) || left.id.localeCompare(right.id);
            }).map(function (transaction) {
                var amountInCents = Math.round(transaction.amount * 100);
                balanceInCents += transaction.kind === "charge" ? amountInCents : -amountInCents;
                return {
                    transaction: transaction,
                    balance: balanceInCents / 100
                };
            });
        }

        function getAccountBalance(account, throughDate) {
            var history = getAccountHistory(account, throughDate);
            var balanceCents = history.length
                ? Math.round(history[history.length - 1].balance * 100)
                : 0;
            account.invoices.forEach(function (invoice) {
                var state = getInvoiceSettlementState(account, invoice, throughDate);
                if (state) balanceCents += Math.round(state.accruedInterest * 100);
            });
            return balanceCents / 100;
        }

        function renderAccounts() {
            customerList.textContent = "";
            accountSelect.textContent = "";
            customerCount.textContent = accounts.length + (accounts.length === 1 ? " account" : " accounts");
            accountPicker.hidden = accounts.length === 0;
            var today = localToday();
            var receivableCents = 0;
            var payableCents = 0;
            accounts.forEach(function (account) {
                var balanceCents = Math.round(getAccountBalance(account, today) * 100);
                if (account.type === "customer" && balanceCents > 0) {
                    receivableCents += balanceCents;
                } else if (account.type === "vendor" && balanceCents > 0) {
                    payableCents += balanceCents;
                }
            });
            document.getElementById("dashboard-receivable").textContent =
                formatRupees(receivableCents / 100);
            document.getElementById("dashboard-payable").textContent =
                formatRupees(payableCents / 100);
            if (accounts.length === 0) {
                selectedAccountId = "";
                customerEmpty.textContent = "No accounts saved yet.";
                customerEmpty.hidden = false;
                customerList.appendChild(customerEmpty);
                return;
            }

            var searchTerm = accountSearch.value.trim().toLocaleLowerCase();
            var visibleAccounts = accounts.filter(function (account) {
                return account.name.toLocaleLowerCase().includes(searchTerm);
            });
            accountSelect.disabled = visibleAccounts.length === 0;
            customerEmpty.hidden = visibleAccounts.length > 0;
            if (visibleAccounts.length === 0) {
                selectedAccountId = "";
                customerEmpty.textContent = "No accounts match that name.";
                customerList.appendChild(customerEmpty);
                return;
            }

            if (!visibleAccounts.some(function (account) {
                return account.id === selectedAccountId;
            })) {
                selectedAccountId = visibleAccounts[0].id;
            }
            visibleAccounts.forEach(function (account) {
                var option = document.createElement("option");
                option.value = account.id;
                option.textContent = account.name + (account.type === "customer"
                    ? " · Customer" : " · Vendor");
                option.selected = account.id === selectedAccountId;
                accountSelect.appendChild(option);
            });

            visibleAccounts.forEach(function (account) {
                if (account.id !== selectedAccountId) return;
                var card = document.createElement("details");
                card.className = "customer-card";

                var header = document.createElement("summary");
                header.className = "customer-card-header";

                var identity = document.createElement("div");
                identity.className = "account-identity";
                var name = document.createElement("h3");
                name.textContent = account.name;
                identity.appendChild(name);

                var type = document.createElement("span");
                type.className = "account-type";
                type.textContent = account.type === "customer" ? "Customer · owes you" : "Vendor · you owe them";
                identity.appendChild(type);
                header.appendChild(identity);

                var history = getAccountHistory(account, today);
                var balance = getAccountBalance(account, today);
                var balanceLabel = balance === 0 ? "Settled" : balance > 0
                    ? (account.type === "customer" ? "Customer owes you" : "You owe vendor")
                    : (account.type === "customer" ? "Customer credit" : "Vendor credit");
                var balanceLine = document.createElement("div");
                balanceLine.className = "account-balance" + (balance < 0 ? " credit" : "");
                balanceLine.textContent = balanceLabel + ": ";
                var balanceValue = document.createElement("strong");
                balanceValue.textContent = formatRupees(Math.abs(balance));
                balanceLine.appendChild(balanceValue);
                header.appendChild(balanceLine);
                card.appendChild(header);

                var cardContent = document.createElement("div");
                cardContent.className = "customer-card-content";
                card.appendChild(cardContent);

                var removeButton = document.createElement("button");
                removeButton.className = "customer-remove";
                removeButton.type = "button";
                removeButton.textContent = "Remove";
                removeButton.setAttribute("aria-label", "Remove " + account.name + " account");
                removeButton.dataset.accountId = account.id;
                cardContent.appendChild(removeButton);

                if (account.phone) {
                    var phone = document.createElement("p");
                    phone.className = "customer-phone";
                    phone.textContent = account.phone;
                    cardContent.appendChild(phone);
                }

                if (account.notes) {
                    var notes = document.createElement("p");
                    notes.className = "customer-notes";
                    notes.textContent = account.notes;
                    cardContent.appendChild(notes);
                }

                var invoiceList = document.createElement("div");
                invoiceList.className = "invoice-list";
                account.invoices.slice().sort(function (left, right) {
                    return right.date.localeCompare(left.date) || right.id.localeCompare(left.id);
                }).forEach(function (invoice) {
                    var invoiceCard = document.createElement("article");
                    invoiceCard.className = "invoice-card";

                    var invoiceHeading = document.createElement("div");
                    invoiceHeading.className = "invoice-heading";
                    var invoiceNumber = document.createElement("strong");
                    invoiceNumber.textContent = invoice.number;
                    var invoiceDate = document.createElement("time");
                    invoiceDate.dateTime = invoice.date;
                    invoiceDate.textContent = invoice.date;
                    invoiceHeading.appendChild(invoiceNumber);
                    invoiceHeading.appendChild(invoiceDate);
                    invoiceCard.appendChild(invoiceHeading);

                    var invoiceDescription = document.createElement("p");
                    invoiceDescription.className = "invoice-description";
                    invoiceDescription.textContent = invoice.description;
                    invoiceCard.appendChild(invoiceDescription);

                    var rateNote = document.createElement("p");
                    rateNote.className = "customer-notes";
                    rateNote.textContent = "Interest: ₹" + invoice.interestRate + " per ₹100 / 30 days";
                    invoiceCard.appendChild(rateNote);

                    var invoiceState = getInvoiceSettlementState(account, invoice, today);
                    var invoicePaid = getInvoicePayments(account, invoice.id).filter(function (payment) {
                        return payment.date <= today;
                    }).reduce(function (total, payment) {
                        return total + Math.round(payment.amount * 100);
                    }, 0) / 100;
                    var invoiceSummary = document.createElement("div");
                    invoiceSummary.className = "invoice-summary";
                    var amountLabel = document.createElement("span");
                    amountLabel.textContent = "Total " + formatRupees(invoice.amount) +
                        " · Paid " + formatRupees(invoicePaid);
                    var dueLabel = document.createElement("strong");
                    dueLabel.textContent = invoiceState.totalDue < 0
                        ? "Credit " + formatRupees(Math.abs(invoiceState.totalDue))
                        : "Total due " + formatRupees(invoiceState.totalDue);
                    invoiceSummary.appendChild(amountLabel);
                    invoiceSummary.appendChild(dueLabel);
                    invoiceCard.appendChild(invoiceSummary);

                    var invoiceBalance = document.createElement("div");
                    invoiceBalance.className = "invoice-balance";
                    [
                        ["Principal due", invoiceState.principal],
                        ["Interest due", invoiceState.interest],
                        ["Total due", invoiceState.totalDue]
                    ].forEach(function (item) {
                        var balanceItem = document.createElement("div");
                        balanceItem.className = "invoice-balance-item";
                        var balanceTitle = document.createElement("span");
                        balanceTitle.textContent = item[0];
                        var balanceAmount = document.createElement("strong");
                        balanceAmount.textContent = item[1] < 0
                            ? "Credit " + formatRupees(Math.abs(item[1]))
                            : formatRupees(item[1]);
                        balanceItem.appendChild(balanceTitle);
                        balanceItem.appendChild(balanceAmount);
                        invoiceBalance.appendChild(balanceItem);
                    });
                    invoiceCard.appendChild(invoiceBalance);

                    var estimateForm = document.createElement("form");
                    estimateForm.className = "invoice-balance-form";
                    estimateForm.dataset.estimateInvoice = invoice.id;
                    var estimateField = document.createElement("div");
                    var estimateLabel = document.createElement("label");
                    estimateLabel.textContent = "Calculate balance through";
                    var estimateDate = document.createElement("input");
                    estimateDate.type = "date";
                    estimateDate.name = "throughDate";
                    estimateDate.value = today;
                    estimateDate.required = true;
                    estimateDate.setAttribute("aria-label", "Date to calculate the balance through");
                    estimateField.appendChild(estimateLabel);
                    estimateField.appendChild(estimateDate);
                    estimateForm.appendChild(estimateField);
                    var estimateButton = document.createElement("button");
                    estimateButton.type = "submit";
                    estimateButton.textContent = "Update";
                    estimateForm.appendChild(estimateButton);
                    invoiceCard.appendChild(estimateForm);
                    invoiceCard.dataset.throughDate = today;

                    var printButton = document.createElement("button");
                    printButton.className = "invoice-print-button";
                    printButton.type = "button";
                    printButton.textContent = "Print / Save invoice as PDF";
                    printButton.dataset.printInvoice = invoice.id;
                    invoiceCard.appendChild(printButton);
                    invoiceList.appendChild(invoiceCard);
                });
                if (account.invoices.length) cardContent.appendChild(invoiceList);

                var invoiceForm = document.createElement("form");
                invoiceForm.className = "account-entry-form";
                invoiceForm.dataset.invoiceForm = account.id;

                function addInvoiceField(labelText, name, type, placeholder, required, className) {
                    var field = document.createElement("div");
                    field.className = "entry-field" + (className ? " " + className : "");
                    var label = document.createElement("label");
                    label.textContent = labelText;
                    var input = document.createElement("input");
                    input.name = name;
                    input.type = type;
                    if (type === "number") {
                        input.min = "0";
                        input.step = "0.01";
                    }
                    if (placeholder) input.placeholder = placeholder;
                    if (required) input.required = true;
                    label.htmlFor = account.id + "-" + name;
                    input.id = label.htmlFor;
                    field.appendChild(label);
                    field.appendChild(input);
                    invoiceForm.appendChild(field);
                    return input;
                }

                var invoiceDescriptionInput = addInvoiceField(
                    account.type === "customer" ? "Sale / product details" : "Purchase / product details",
                    "description", "text", "Bulk product description", true, "entry-description");
                invoiceDescriptionInput.maxLength = 160;
                var invoiceAmountInput = addInvoiceField("Invoice total (₹)", "amount", "number", "", true);
                invoiceAmountInput.min = "0.01";
                var invoiceDateInput = addInvoiceField("Invoice date", "date", "date", "", true);
                var initialPaymentInput = addInvoiceField("Paid now (₹)", "initialPayment", "number", "", false);
                initialPaymentInput.min = "0";
                var invoiceRateInput = addInvoiceField("Interest (₹ / ₹100 / 30 days)", "interestRate", "number", "", true);
                invoiceRateInput.min = "0";
                invoiceRateInput.value = "2";
                invoiceRateInput.step = "0.01";

                var createInvoiceButton = document.createElement("button");
                createInvoiceButton.type = "submit";
                createInvoiceButton.textContent = "Create invoice";
                invoiceForm.appendChild(createInvoiceButton);
                cardContent.appendChild(invoiceForm);

                var paymentForm = document.createElement("form");
                paymentForm.className = "account-entry-form";
                paymentForm.dataset.paymentForm = account.id;

                var paymentInvoiceField = document.createElement("div");
                paymentInvoiceField.className = "entry-field entry-note";
                var paymentInvoiceLabel = document.createElement("label");
                paymentInvoiceLabel.textContent = "Apply payment to invoice";
                var paymentInvoiceSelect = document.createElement("select");
                paymentInvoiceSelect.name = "invoiceId";
                paymentInvoiceSelect.setAttribute("aria-label", "Invoice for this payment");
                var unallocatedOption = document.createElement("option");
                unallocatedOption.value = "";
                unallocatedOption.textContent = "Unallocated / account credit";
                paymentInvoiceSelect.appendChild(unallocatedOption);
                account.invoices.forEach(function (invoice) {
                    var option = document.createElement("option");
                    option.value = invoice.id;
                    var currentInvoiceState = getInvoiceSettlementState(account, invoice, today);
                    option.textContent = invoice.number + " · due " +
                        formatRupees(Math.max(0, currentInvoiceState.totalDue));
                    paymentInvoiceSelect.appendChild(option);
                });
                paymentInvoiceLabel.htmlFor = account.id + "-payment-invoice";
                paymentInvoiceSelect.id = paymentInvoiceLabel.htmlFor;
                paymentInvoiceField.appendChild(paymentInvoiceLabel);
                paymentInvoiceField.appendChild(paymentInvoiceSelect);
                paymentForm.appendChild(paymentInvoiceField);

                var paymentAmountField = document.createElement("div");
                paymentAmountField.className = "entry-field";
                var paymentAmountLabel = document.createElement("label");
                paymentAmountLabel.textContent = "Payment amount (₹)";
                var paymentAmountInput = document.createElement("input");
                paymentAmountInput.name = "amount";
                paymentAmountInput.type = "number";
                paymentAmountInput.min = "0.01";
                paymentAmountInput.step = "0.01";
                paymentAmountInput.setAttribute("aria-label", "Payment amount in rupees");
                paymentAmountInput.required = true;
                paymentAmountLabel.htmlFor = account.id + "-payment-amount";
                paymentAmountInput.id = paymentAmountLabel.htmlFor;
                paymentAmountField.appendChild(paymentAmountLabel);
                paymentAmountField.appendChild(paymentAmountInput);
                paymentForm.appendChild(paymentAmountField);

                var paymentDateField = document.createElement("div");
                paymentDateField.className = "entry-field";
                var paymentDateLabel = document.createElement("label");
                paymentDateLabel.textContent = "Payment date";
                var paymentDateInput = document.createElement("input");
                paymentDateInput.name = "date";
                paymentDateInput.type = "date";
                paymentDateInput.setAttribute("aria-label", "Payment date");
                paymentDateInput.required = true;
                paymentDateLabel.htmlFor = account.id + "-payment-date";
                paymentDateInput.id = paymentDateLabel.htmlFor;
                paymentDateField.appendChild(paymentDateLabel);
                paymentDateField.appendChild(paymentDateInput);
                paymentForm.appendChild(paymentDateField);

                var paymentNoteField = document.createElement("div");
                paymentNoteField.className = "entry-field entry-note";
                var paymentNoteLabel = document.createElement("label");
                paymentNoteLabel.textContent = "Payment note (optional)";
                var paymentNoteInput = document.createElement("input");
                paymentNoteInput.name = "note";
                paymentNoteInput.type = "text";
                paymentNoteInput.maxLength = 120;
                paymentNoteInput.setAttribute("aria-label", "Payment note, optional");
                paymentNoteLabel.htmlFor = account.id + "-payment-note";
                paymentNoteInput.id = paymentNoteLabel.htmlFor;
                paymentNoteField.appendChild(paymentNoteLabel);
                paymentNoteField.appendChild(paymentNoteInput);
                paymentForm.appendChild(paymentNoteField);

                var addPaymentButton = document.createElement("button");
                addPaymentButton.type = "submit";
                addPaymentButton.textContent = account.type === "customer" ? "Record payment received" : "Record payment made";
                paymentForm.appendChild(addPaymentButton);
                cardContent.appendChild(paymentForm);

                var ledger = document.createElement("ul");
                ledger.className = "account-ledger";
                history.slice().reverse().forEach(function (item) {
                    var row = document.createElement("li");
                    row.className = "ledger-row";

                    var rowTop = document.createElement("div");
                    rowTop.className = "ledger-row-top";
                    var description = document.createElement("span");
                    var linkedInvoice = account.invoices.find(function (invoice) {
                        return invoice.id === item.transaction.invoiceId;
                    });
                    description.textContent = linkedInvoice
                        ? (item.transaction.kind === "charge"
                            ? linkedInvoice.number + " · " + linkedInvoice.description
                            : (account.type === "customer" ? "Payment received · " : "Payment made · ") + linkedInvoice.number)
                        : (item.transaction.kind === "charge"
                            ? (account.type === "customer" ? "Amount owed added" : "Amount owed to vendor added")
                            : (account.type === "customer" ? "Payment received" : "Payment made"));
                    if (item.transaction.note) description.textContent += " · " + item.transaction.note;
                    var date = document.createElement("span");
                    date.textContent = item.transaction.date;
                    rowTop.appendChild(description);
                    rowTop.appendChild(date);
                    row.appendChild(rowTop);

                    var rowBottom = document.createElement("div");
                    rowBottom.className = "ledger-row-bottom";
                    var change = document.createElement("span");
                    change.textContent = (item.transaction.kind === "charge" ? "+" : "−") +
                        formatRupees(item.transaction.amount);
                    var runningBalance = document.createElement("span");
                    runningBalance.textContent = (item.balance < 0 ? "Credit " : "Balance ") +
                        formatRupees(Math.abs(item.balance));
                    rowBottom.appendChild(change);
                    rowBottom.appendChild(runningBalance);
                    row.appendChild(rowBottom);
                    ledger.appendChild(row);
                });
                if (history.length) cardContent.appendChild(ledger);

                customerList.appendChild(card);
            });
        }

        accountSelect.addEventListener("change", function () {
            selectedAccountId = accountSelect.value;
            renderAccounts();
            showBookMessage("", false);
        });

        accountSearch.addEventListener("input", renderAccounts);

        try {
            var storedAccounts = window.localStorage.getItem(accountStorageKey);
            if (storedAccounts !== null) {
                var parsedAccounts = JSON.parse(storedAccounts);
                if (!Array.isArray(parsedAccounts)) throw new Error("Stored accounts are not a list.");
                accounts = parsedAccounts.map(normalizeAccount);
            } else {
                var previousAccounts = window.localStorage.getItem(previousAccountStorageKey);
                if (previousAccounts === null) {
                    previousAccounts = window.localStorage.getItem(olderAccountStorageKey);
                }
                var legacyCustomers = window.localStorage.getItem(legacyCustomerStorageKey);
                if (previousAccounts !== null) {
                    var parsedPreviousAccounts = JSON.parse(previousAccounts);
                    if (!Array.isArray(parsedPreviousAccounts)) throw new Error("Stored accounts are not a list.");
                    accounts = parsedPreviousAccounts.map(normalizeAccount);
                    if (!storeAccounts(accounts)) throw new Error("Could not migrate saved accounts.");
                } else if (legacyCustomers !== null) {
                    var parsedCustomers = JSON.parse(legacyCustomers);
                    if (!Array.isArray(parsedCustomers)) throw new Error("Stored customers are not a list.");
                    accounts = parsedCustomers.map(normalizeAccount);
                    if (!storeAccounts(accounts)) throw new Error("Could not migrate saved customers.");
                }
            }
            renderAccounts();
        } catch (error) {
            appLogger.error("Unable to load Katha Book records from browser storage.");
            showBookMessage("Could not load saved accounts. Browser storage may be unavailable or corrupted.", true);
            customerSubmit.disabled = true;
        }

        customerForm.addEventListener("submit", function (event) {
            event.preventDefault();
            var name = document.getElementById("customer-name").value.trim();
            if (!name) {
                showBookMessage("Enter a customer or vendor name.", true);
                return;
            }

            var account = {
                id: Date.now().toString() + "-" + Math.random().toString(36).slice(2, 8),
                type: document.getElementById("account-type").value,
                name: name,
                phone: document.getElementById("customer-phone").value.trim(),
                notes: document.getElementById("customer-notes").value.trim(),
                invoices: [],
                transactions: []
            };
            var updatedAccounts = accounts.concat([account]);
            if (storeAccounts(updatedAccounts)) {
                accounts = updatedAccounts;
                selectedAccountId = account.id;
                accountSearch.value = "";
                renderAccounts();
                customerForm.reset();
                showBookMessage("Account saved in this browser.", false);
                appLogger.info("Katha Book account saved.");
            }
        });

        function createRecordId(prefix) {
            return prefix + "-" + Date.now().toString() + "-" + Math.random().toString(36).slice(2, 8);
        }

        customerList.addEventListener("submit", function (event) {
            var estimateForm = event.target.closest("form[data-estimate-invoice]");
            if (estimateForm) {
                event.preventDefault();
                var estimateAccount = accounts.find(function (record) {
                    return record.invoices.some(function (invoice) {
                        return invoice.id === estimateForm.dataset.estimateInvoice;
                    });
                });
                var estimateInvoice = estimateAccount && estimateAccount.invoices.find(function (invoice) {
                    return invoice.id === estimateForm.dataset.estimateInvoice;
                });
                var throughDate = estimateForm.querySelector('[name="throughDate"]').value;
                if (!estimateInvoice || !throughDate) {
                    showBookMessage("Choose a date and a valid invoice to estimate.", true);
                    return;
                }
                if (throughDate < estimateInvoice.date) {
                    showBookMessage("The balance date cannot be before the invoice date.", true);
                    return;
                }

                var estimatedState = getInvoiceSettlementState(estimateAccount, estimateInvoice, throughDate);
                var invoiceCard = estimateForm.closest(".invoice-card");
                var balanceAmounts = invoiceCard.querySelectorAll(".invoice-balance-item strong");
                balanceAmounts[0].textContent = formatRupees(estimatedState.principal);
                balanceAmounts[1].textContent = formatRupees(estimatedState.interest);
                balanceAmounts[2].textContent = estimatedState.totalDue < 0
                    ? "Credit " + formatRupees(Math.abs(estimatedState.totalDue))
                    : formatRupees(estimatedState.totalDue);
                invoiceCard.dataset.throughDate = throughDate;
                invoiceCard.querySelector(".invoice-summary strong").textContent =
                    estimatedState.totalDue < 0
                        ? "Credit " + formatRupees(Math.abs(estimatedState.totalDue))
                        : "Total due " + formatRupees(estimatedState.totalDue);
                showBookMessage("Balance updated through " + throughDate + ".", false);
                appLogger.info("Invoice balance estimate updated.");
                return;
            }

            var invoiceForm = event.target.closest("form[data-invoice-form]");
            var paymentForm = event.target.closest("form[data-payment-form]");
            var form = invoiceForm || paymentForm;
            if (!form) return;
            event.preventDefault();

            var account = accounts.find(function (record) {
                return record.id === (invoiceForm ? invoiceForm.dataset.invoiceForm : paymentForm.dataset.paymentForm);
            });
            if (!account) {
                showBookMessage("Could not find this account. Reload the page and try again.", true);
                return;
            }

            var invoice;
            var transactionsToAdd;
            if (invoiceForm) {
                var description = form.querySelector('[name="description"]').value.trim();
                var amount = Number(form.querySelector('[name="amount"]').value);
                var invoiceDate = form.querySelector('[name="date"]').value;
                var initialPayment = Number(form.querySelector('[name="initialPayment"]').value || 0);
                var interestRate = Number(form.querySelector('[name="interestRate"]').value);
                if (!description || !Number.isFinite(amount) || amount <= 0 ||
                        !Number.isFinite(initialPayment) || initialPayment < 0 ||
                        !Number.isFinite(interestRate) || interestRate < 0 || !invoiceDate) {
                    showBookMessage("Enter the description, total, invoice date, and a non-negative interest rate. Initial payment cannot be negative.", true);
                    return;
                }

                var invoiceId = createRecordId("invoice");
                invoice = {
                    id: invoiceId,
                    number: "VIH-" + Date.now().toString(),
                    description: description,
                    amount: Math.round(amount * 100) / 100,
                    date: invoiceDate,
                    interestRate: interestRate
                };
                transactionsToAdd = [{
                    id: invoiceId + "-charge",
                    kind: "charge",
                    amount: invoice.amount,
                    date: invoiceDate,
                    note: description,
                    invoiceId: invoiceId
                }];
                if (initialPayment > 0) {
                    transactionsToAdd.push({
                        id: invoiceId + "-initial-payment",
                        kind: "payment",
                        amount: Math.round(initialPayment * 100) / 100,
                        date: invoiceDate,
                        note: "Payment at sale",
                        invoiceId: invoiceId
                    });
                }
            } else {
                var paymentAmount = Number(form.querySelector('[name="amount"]').value);
                var paymentDate = form.querySelector('[name="date"]').value;
                var paymentInvoiceId = form.querySelector('[name="invoiceId"]').value;
                if (!Number.isFinite(paymentAmount) || paymentAmount <= 0 || !paymentDate) {
                    showBookMessage("Enter a positive payment amount and the payment date.", true);
                    return;
                }
                if (paymentInvoiceId && !account.invoices.some(function (record) {
                    return record.id === paymentInvoiceId;
                })) {
                    showBookMessage("Choose a valid invoice for this payment.", true);
                    return;
                }
                var linkedInvoice = paymentInvoiceId ? account.invoices.find(function (record) {
                    return record.id === paymentInvoiceId;
                }) : null;
                if (linkedInvoice && paymentDate < linkedInvoice.date) {
                    showBookMessage("A payment date cannot be before its invoice date.", true);
                    return;
                }
                transactionsToAdd = [{
                    id: createRecordId("payment"),
                    kind: "payment",
                    amount: Math.round(paymentAmount * 100) / 100,
                    date: paymentDate,
                    note: form.querySelector('[name="note"]').value.trim(),
                    invoiceId: paymentInvoiceId
                }];
            }

            var updatedAccounts = accounts.map(function (record) {
                if (record.id !== account.id) return record;
                return {
                    id: record.id,
                    type: record.type,
                    name: record.name,
                    phone: record.phone,
                    notes: record.notes,
                    invoices: invoice ? record.invoices.concat([invoice]) : record.invoices,
                    transactions: record.transactions.concat(transactionsToAdd)
                };
            });
            if (storeAccounts(updatedAccounts)) {
                accounts = updatedAccounts;
                renderAccounts();
                showBookMessage(invoice ? "Invoice saved to the account." : "Payment recorded.", false);
                appLogger.info(invoice ? "Katha Book invoice saved." : "Katha Book payment recorded.");
            }
        });

        function appendPrintText(parent, tagName, text, className) {
            var element = document.createElement(tagName);
            element.textContent = text;
            if (className) element.className = className;
            parent.appendChild(element);
            return element;
        }

        function renderPrintableInvoice(account, invoice, throughDate) {
            invoicePrintSheet.textContent = "";
            appendPrintText(invoicePrintSheet, "h1", "VIHAN Calculator");
            appendPrintText(invoicePrintSheet, "p", "INVOICE");
            appendPrintText(invoicePrintSheet, "p", "Invoice number: " + invoice.number);
            appendPrintText(invoicePrintSheet, "p", "Invoice date: " + invoice.date);
            appendPrintText(invoicePrintSheet, "p", "Balance calculated through: " + throughDate);

            appendPrintText(invoicePrintSheet, "h2",
                account.type === "customer" ? "Customer" : "Vendor");
            appendPrintText(invoicePrintSheet, "p", account.name);
            if (account.phone) appendPrintText(invoicePrintSheet, "p", "Phone: " + account.phone);
            if (account.notes) appendPrintText(invoicePrintSheet, "p", "Address / notes: " + account.notes);

            var itemsTable = document.createElement("table");
            var itemsHead = document.createElement("thead");
            var itemsHeader = document.createElement("tr");
            ["Product / service", "Invoice amount"].forEach(function (heading) {
                appendPrintText(itemsHeader, "th", heading);
            });
            itemsHead.appendChild(itemsHeader);
            itemsTable.appendChild(itemsHead);
            var itemsBody = document.createElement("tbody");
            var itemRow = document.createElement("tr");
            appendPrintText(itemRow, "td", invoice.description);
            appendPrintText(itemRow, "td", formatRupees(invoice.amount));
            itemsBody.appendChild(itemRow);
            itemsTable.appendChild(itemsBody);
            invoicePrintSheet.appendChild(itemsTable);

            appendPrintText(invoicePrintSheet, "p",
                "Interest: ₹" + invoice.interestRate + " per ₹100 for each 30-day period (simple interest on outstanding principal).");

            var payments = getInvoicePayments(account, invoice.id).filter(function (payment) {
                return payment.date <= throughDate;
            });
            appendPrintText(invoicePrintSheet, "h2", "Payment history");
            if (payments.length) {
                var paymentTable = document.createElement("table");
                var paymentHead = document.createElement("thead");
                var paymentHeader = document.createElement("tr");
                ["Date", "Payment details", "Amount"].forEach(function (heading) {
                    appendPrintText(paymentHeader, "th", heading);
                });
                paymentHead.appendChild(paymentHeader);
                paymentTable.appendChild(paymentHead);
                var paymentBody = document.createElement("tbody");
                payments.forEach(function (payment) {
                    var row = document.createElement("tr");
                    appendPrintText(row, "td", payment.date);
                    appendPrintText(row, "td", payment.note || "Payment");
                    appendPrintText(row, "td", formatRupees(payment.amount));
                    paymentBody.appendChild(row);
                });
                paymentTable.appendChild(paymentBody);
                invoicePrintSheet.appendChild(paymentTable);
            } else {
                appendPrintText(invoicePrintSheet, "p", "No payments recorded yet.");
            }

            var state = getInvoiceSettlementState(account, invoice, throughDate);
            var totalPaid = payments.reduce(function (total, payment) {
                return total + Math.round(payment.amount * 100);
            }, 0) / 100;
            var total = document.createElement("div");
            total.className = "print-total";
            appendPrintText(total, "p", "Invoice total: " + formatRupees(invoice.amount));
            appendPrintText(total, "p", "Total payments received: " + formatRupees(totalPaid));
            appendPrintText(total, "p", "Principal remaining: " + formatRupees(state.principal));
            appendPrintText(total, "p", "Interest outstanding: " + formatRupees(state.interest));
            appendPrintText(total, "p", state.totalDue < 0
                ? "Credit balance: " + formatRupees(Math.abs(state.totalDue))
                : "Total balance due: " + formatRupees(state.totalDue), "print-grand-total");
            invoicePrintSheet.appendChild(total);
            appendPrintText(invoicePrintSheet, "p", "Thank you for your business.");
            appendPrintText(invoicePrintSheet, "p", "Generated from VIHAN Calculator Katha Book.");
        }

        customerList.addEventListener("click", function (event) {
            var printButton = event.target.closest("button[data-print-invoice]");
            if (printButton) {
                var printAccount = accounts.find(function (record) {
                    return record.invoices.some(function (invoice) {
                        return invoice.id === printButton.dataset.printInvoice;
                    });
                });
                if (!printAccount) {
                    showBookMessage("Could not find this invoice. Reload the page and try again.", true);
                    return;
                }
                var printInvoice = printAccount.invoices.find(function (invoice) {
                    return invoice.id === printButton.dataset.printInvoice;
                });
                var printCard = printButton.closest(".invoice-card");
                var printThroughDate = printCard.dataset.throughDate || localToday();
                renderPrintableInvoice(printAccount, printInvoice, printThroughDate);
                invoicePrintSheet.hidden = false;
                window.onafterprint = function () {
                    invoicePrintSheet.hidden = true;
                };
                window.print();
                return;
            }

            var button = event.target.closest("button[data-account-id]");
            if (!button) return;

            var account = accounts.find(function (record) {
                return record.id === button.dataset.accountId;
            });
            if (!account || !window.confirm("Remove this account and all its ledger entries?")) return;

            var updatedAccounts = accounts.filter(function (record) {
                return record.id !== account.id;
            });
            if (storeAccounts(updatedAccounts)) {
                accounts = updatedAccounts;
                renderAccounts();
                showBookMessage("Account removed.", false);
                appLogger.info("Katha Book account removed.");
            }
        });
    }());
</script>
</body>
</html>
