// FinanceApp Personal - Main Logic
// Core state and LocalStorage sync

const STORAGE_KEY = 'finance_app_data';

// Default categories
const DEFAULT_CATEGORIES = {
    expense: ['Alquiler/Hipoteca', 'Alimentación', 'Transporte', 'Servicios', 'Salud', 'Educación', 'Ocio', 'Compras', 'Otros'],
    income: ['Sueldo', 'Venta', 'Inversión', 'Regalo', 'Préstamo', 'Otros']
};

let state = {
    transactions: [],
    categories: DEFAULT_CATEGORIES,
    pendingConfirmations: [],
    lastConfirmed: null
};

// --- Initialization ---

async function init() {
    loadState();
    setupEventListeners();
    render();
    checkRecurring();
    lucide.createIcons();
}

function loadState() {
    const data = localStorage.getItem(STORAGE_KEY);
    if (data) {
        state = JSON.parse(data);
    } else {
        // Mock data for demo
        state.transactions = [
            { id: '1', name: 'Sueldo Mensual', amount: 3500, type: 'income', category: 'Sueldo', date: new Date().toISOString().split('T')[0], frequency: 'monthly' },
            { id: '2', name: 'Alquiler Septiembre', amount: 1200, type: 'expense', category: 'Alquiler/Hipoteca', date: new Date().toISOString().split('T')[0], frequency: 'monthly' },
            { id: '3', name: 'Supermercado', amount: 154.20, type: 'expense', category: 'Alimentación', date: new Date().toISOString().split('T')[0], frequency: 'once' }
        ];
        saveState();
    }
}

function saveState() {
    localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
}

// --- CRUD Operations ---

function addTransaction(transaction) {
    state.transactions.push({
        id: Date.now().toString(),
        createdAt: new Date().toISOString(),
        ...transaction
    });
    saveState();
    render();
}

function deleteTransaction(id) {
    state.transactions = state.transactions.filter(t => t.id !== id);
    saveState();
    render();
}

// --- UI Logic ---

const modal = document.getElementById('transaction-modal');
const form = document.getElementById('transaction-form');
const addBtn = document.getElementById('add-transaction-btn');
const closeBtn = document.getElementById('close-modal');

function setupEventListeners() {
    addBtn.addEventListener('click', () => {
        openModal();
    });

    closeBtn.addEventListener('click', () => {
        closeModal();
    });

    form.addEventListener('submit', (e) => {
        e.preventDefault();
        const formData = {
            type: form.type.value,
            amount: parseFloat(form.amount.value),
            name: form.name.value,
            category: form.category.value,
            subcategory: form.subcategory.value,
            date: form.date.value,
            frequency: form.frequency.value,
            notes: form.notes.value
        };
        addTransaction(formData);
        closeModal();
    });

    document.getElementById('type').addEventListener('change', updateCategorySelect);
}

function openModal() {
    modal.style.display = 'flex';
    document.getElementById('date').valueAsDate = new Date();
    updateCategorySelect();
}

function closeModal() {
    modal.style.display = 'none';
    form.reset();
}

function updateCategorySelect() {
    const type = document.getElementById('type').value;
    const catSelect = document.getElementById('category');
    const categories = state.categories[type];
    
    catSelect.innerHTML = categories.map(cat => `<option value="${cat}">${cat}</option>`).join('');
}

// --- Rendering ---

function render() {
    const currentMonth = new Date().getMonth();
    const currentYear = new Date().getFullYear();
    
    // Filter for current month as requested
    const filteredTransactions = state.transactions.filter(t => {
        const d = new Date(t.date);
        return d.getMonth() === currentMonth && d.getFullYear() === currentYear;
    });

    renderStats(filteredTransactions);
    renderTransactionsTable(filteredTransactions);
    updateCharts(filteredTransactions);
    updateBadges();
}

function renderStats(transactions) {
    const income = transactions.filter(t => t.type === 'income').reduce((sum, t) => sum + t.amount, 0);
    const expense = transactions.filter(t => t.type === 'expense').reduce((sum, t) => sum + t.amount, 0);
    const balance = income - expense;

    document.getElementById('total-income').textContent = formatCurrency(income);
    document.getElementById('total-expense').textContent = formatCurrency(expense);
    document.getElementById('total-balance').textContent = formatCurrency(balance);
}

function renderTransactionsTable(transactions) {
    const body = document.getElementById('transactions-body');
    body.innerHTML = transactions.sort((a,b) => new Date(b.date) - new Date(a.date)).map(t => `
        <tr>
            <td>${formatDateShort(t.date)}</td>
            <td style="font-weight: 500;">${t.name}</td>
            <td><span class="category-tag">${t.category}</span></td>
            <td style="color: var(--text-secondary);">${translateFrequency(t.frequency)}</td>
            <td style="text-align: right; font-weight: 600;" class="${t.type === 'income' ? 'income' : 'expense'}">
                ${t.type === 'income' ? '+' : '-'}${formatCurrency(t.amount)}
            </td>
            <td style="text-align: right;">
                <button onclick="window.deleteTransaction('${t.id}')" style="background: none; border: none; color: var(--text-secondary); cursor: pointer; padding: 4px;">
                    <i data-lucide="trash-2" style="width: 18px; height: 18px;"></i>
                </button>
            </td>
        </tr>
    `).join('');
    
    lucide.createIcons();
}

function updateBadges() {
    document.getElementById('pending-badge').textContent = state.pendingConfirmations.length;
}

// --- Recurring Business Logic ---
// Manual confirmation logic for recurring items

function checkRecurring() {
    // Logic: Look for transactions with frequency != 'once'
    // This would normally check if the current date is past the next expected date
    // For this prototype, we'll simulate check
    console.log("Checking for recurring updates...");
}

// --- Helpers ---

function formatCurrency(val) {
    return new Intl.NumberFormat('es-ES', { style: 'currency', currency: 'EUR' }).format(val);
}

function formatDateShort(dateStr) {
    const d = new Date(dateStr);
    return d.toLocaleDateString('es-ES', { day: '2-digit', month: 'short' });
}

function translateFrequency(f) {
    const map = { once: 'Puntual', daily: 'Diario', weekly: 'Semanal', monthly: 'Mensual', yearly: 'Anual' };
    return map[f] || f;
}

// Export for window access (demo purposes)
window.deleteTransaction = deleteTransaction;

// Start the app
document.addEventListener('DOMContentLoaded', init);

// Dummy placeholder for charts.js
function updateCharts(transactions) {
    if (window.refreshCharts) window.refreshCharts(transactions);
}
