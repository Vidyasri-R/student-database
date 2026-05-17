document.addEventListener('DOMContentLoaded', function() {
    // Initialize tooltips
    const tooltipTriggerList = document.querySelectorAll('[data-bs-toggle="tooltip"]');
    const tooltipList = [...tooltipTriggerList].map(tooltipTriggerEl => new bootstrap.Tooltip(tooltipTriggerEl));
    
    // Initialize popovers
    const popoverTriggerList = document.querySelectorAll('[data-bs-toggle="popover"]');
    const popoverList = [...popoverTriggerList].map(popoverTriggerEl => new bootstrap.Popover(popoverTriggerEl));
    
    // Handle delete confirmations
    const deleteButtons = document.querySelectorAll('.delete-btn');
    deleteButtons.forEach(button => {
        button.addEventListener('click', function(e) {
            if (!confirm('Are you sure you want to delete this record? This action cannot be undone.')) {
                e.preventDefault();
            }
        });
    });
    
    // Grade calculator
    const marksInput = document.getElementById('marks');
    const gradeSelect = document.getElementById('grade');
    
    if (marksInput && gradeSelect) {
        marksInput.addEventListener('input', function() {
            const marks = parseFloat(this.value);
            if (!isNaN(marks)) {
                let grade = '';
                
                if (marks >= 90) grade = 'A+';
                else if (marks >= 85) grade = 'A';
                else if (marks >= 80) grade = 'A-';
                else if (marks >= 75) grade = 'B+';
                else if (marks >= 70) grade = 'B';
                else if (marks >= 65) grade = 'B-';
                else if (marks >= 60) grade = 'C+';
                else if (marks >= 55) grade = 'C';
                else if (marks >= 50) grade = 'C-';
                else if (marks >= 45) grade = 'D+';
                else if (marks >= 40) grade = 'D';
                else grade = 'F';
                
                gradeSelect.value = grade;
            }
        });
    }
    
    // Add date picker defaults
    const dateInputs = document.querySelectorAll('input[type="date"]');
    dateInputs.forEach(input => {
        if (!input.value) {
            const today = new Date().toISOString().split('T')[0];
            input.value = today;
        }
    });
    
    // Data tables search functionality
    const searchInput = document.querySelector('.table-search');
    const dataTables = document.querySelectorAll('.data-table');
    
    if (searchInput && dataTables.length > 0) {
        searchInput.addEventListener('keyup', function() {
            const searchText = this.value.toLowerCase();
            
            dataTables.forEach(table => {
                const rows = table.querySelectorAll('tbody tr');
                rows.forEach(row => {
                    const text = row.textContent.toLowerCase();
                    row.style.display = text.includes(searchText) ? '' : 'none';
                });
            });
        });
    }
    
    // Auto-hide alerts
    const alerts = document.querySelectorAll('.alert-dismissible');
    alerts.forEach(alert => {
        setTimeout(() => {
            const bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        }, 5000);
    });
});

// CSV export function
function exportTableToCSV(tableId, filename) {
    const table = document.getElementById(tableId);
    if (!table) return;
    
    let csv = [];
    const rows = table.querySelectorAll('tr');
    
    rows.forEach(row => {
        const cols = row.querySelectorAll('td, th');
        const rowData = [];
        cols.forEach(col => {
            rowData.push(col.textContent.trim());
        });
        csv.push(rowData.join(','));
    });
    
    const csvContent = csv.join('\\n');
    const blob = new Blob([csvContent], { type: 'text/csv' });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = filename + '.csv';
    a.click();
    window.URL.revokeObjectURL(url);
}

// Achievement animation
function animateAchievements() {
    const achievements = document.querySelectorAll('.achievement-badge');
    achievements.forEach((achievement, index) => {
        setTimeout(() => {
            achievement.style.opacity = '1';
            achievement.style.transform = 'scale(1)';
        }, index * 200);
    });
}
