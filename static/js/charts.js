// Chart.js configurations for data visualization

/**
 * Initialize performance chart
 */
function initPerformanceChart(coursesJSON, marksJSON) {
    const ctx = document.getElementById('performanceChart');
    if (!ctx) return;
    
    const courses = JSON.parse(coursesJSON);
    const marks = JSON.parse(marksJSON);
    
    new Chart(ctx, {
        type: 'line',
        data: {
            labels: courses,
            datasets: [{
                label: 'Marks',
                data: marks,
                borderColor: '#0d6efd',
                backgroundColor: 'rgba(13, 110, 253, 0.1)',
                borderWidth: 2,
                fill: true,
                tension: 0.4
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    labels: {
                        color: '#ffffff'
                    }
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    max: 100,
                    ticks: {
                        color: '#ffffff'
                    },
                    grid: {
                        color: '#444444'
                    }
                },
                x: {
                    ticks: {
                        color: '#ffffff'
                    },
                    grid: {
                        color: '#444444'
                    }
                }
            }
        }
    });
}

/**
 * Initialize attendance donut chart
 */
function initAttendanceDonutChart(present, absent, late) {
    const ctx = document.getElementById('attendanceDonutChart');
    if (!ctx) return;
    
    new Chart(ctx, {
        type: 'doughnut',
        data: {
            labels: ['Present', 'Absent', 'Late'],
            datasets: [{
                data: [present, absent, late],
                backgroundColor: [
                    '#198754',  // Green for present
                    '#dc3545',  // Red for absent
                    '#ffc107'   // Yellow for late
                ],
                borderWidth: 2,
                borderColor: '#ffffff'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: {
                        color: '#ffffff',
                        padding: 20
                    }
                }
            }
        }
    });
}

/**
 * Initialize attendance summary chart
 */
function initAttendanceChart(chartData) {
    const ctx = document.getElementById('attendanceChart');
    if (!ctx) return;
    
    const data = JSON.parse(chartData);
    
    new Chart(ctx, {
        type: 'bar',
        data: data,
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    labels: {
                        color: '#ffffff'
                    }
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        color: '#ffffff'
                    },
                    grid: {
                        color: '#444444'
                    }
                },
                x: {
                    ticks: {
                        color: '#ffffff'
                    },
                    grid: {
                        color: '#444444'
                    }
                }
            }
        }
    });
}

/**
 * Initialize GPA radar chart
 */
function initGPARadarChart(gpaData) {
    const ctx = document.getElementById('gpaRadarChart');
    if (!ctx) return;
    
    new Chart(ctx, {
        type: 'radar',
        data: {
            labels: ['Academic Performance', 'Attendance Rate', 'Course Completion', 'Assignment Scores', 'Exam Performance'],
            datasets: [{
                label: 'Student Performance',
                data: gpaData,
                borderColor: '#0d6efd',
                backgroundColor: 'rgba(13, 110, 253, 0.2)',
                borderWidth: 2,
                pointBackgroundColor: '#0d6efd',
                pointBorderColor: '#ffffff',
                pointHoverBackgroundColor: '#ffffff',
                pointHoverBorderColor: '#0d6efd'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    labels: {
                        color: '#ffffff'
                    }
                }
            },
            scales: {
                r: {
                    beginAtZero: true,
                    max: 100,
                    ticks: {
                        color: '#ffffff'
                    },
                    grid: {
                        color: '#444444'
                    },
                    pointLabels: {
                        color: '#ffffff'
                    }
                }
            }
        }
    });
}
