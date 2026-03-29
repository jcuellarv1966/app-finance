// FinanceApp Personal - Charts Module

let cashflowChart = null;
let categoryChart = null;

export function refreshCharts(transactions) {
    renderCashflow(transactions);
    renderCategories(transactions);
}

function renderCashflow(transactions) {
    const ctx = document.getElementById('cashflow-chart').getContext('2d');
    
    // Process data by date (simplified)
    const dailyData = {};
    transactions.forEach(t => {
        const day = new Date(t.date).getDate();
        if (!dailyData[day]) dailyData[day] = { income: 0, expense: 0 };
        dailyData[day][t.type] += t.amount;
    });

    const labels = Array.from({length: 31}, (_, i) => i + 1);
    const incomeData = labels.map(l => dailyData[l]?.income || 0);
    const expenseData = labels.map(l => dailyData[l]?.expense || 0);

    if (cashflowChart) cashflowChart.destroy();

    cashflowChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: labels,
            datasets: [
                {
                    label: 'Ingresos',
                    data: incomeData,
                    borderColor: '#10b981',
                    backgroundColor: 'rgba(16, 185, 129, 0.1)',
                    fill: true,
                    tension: 0.4
                },
                {
                    label: 'Gastos',
                    data: expenseData,
                    borderColor: '#f43f5e',
                    backgroundColor: 'rgba(244, 63, 94, 0.1)',
                    fill: true,
                    tension: 0.4
                }
            ]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: { grid: { color: 'rgba(255,255,255,0.05)' }, ticks: { color: '#94a3b8' } },
                x: { grid: { display: false }, ticks: { color: '#94a3b8' } }
            }
        }
    });
}

function renderCategories(transactions) {
    const ctx = document.getElementById('category-chart').getContext('2d');
    const expenses = transactions.filter(t => t.type === 'expense');
    
    const catData = {};
    expenses.forEach(t => {
        catData[t.category] = (catData[t.category] || 0) + t.amount;
    });

    const labels = Object.keys(catData);
    const data = Object.values(catData);

    if (categoryChart) categoryChart.destroy();

    categoryChart = new Chart(ctx, {
        type: 'doughnut',
        data: {
            labels: labels,
            datasets: [{
                data: data,
                backgroundColor: [
                    '#6366f1', '#8b5cf6', '#ec4899', '#f43f5e', '#f59e0b', '#10b981', '#06b6d4'
                ],
                borderWidth: 0
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { position: 'bottom', labels: { color: '#94a3b8', boxWidth: 12, padding: 15 } }
            },
            cutout: '70%'
        }
    });
}

// Make available to main.js
window.refreshCharts = refreshCharts;
