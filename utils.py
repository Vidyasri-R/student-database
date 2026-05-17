from models import Student, Course, Enrollment, Grade, Attendance, Achievement, StudentAchievement
from datetime import datetime

def calculate_grade(marks):
    """Calculate letter grade based on marks"""
    if marks >= 90: return 'A+'
    elif marks >= 85: return 'A'
    elif marks >= 80: return 'A-'
    elif marks >= 75: return 'B+'
    elif marks >= 70: return 'B'
    elif marks >= 65: return 'B-'
    elif marks >= 60: return 'C+'
    elif marks >= 55: return 'C'
    elif marks >= 50: return 'C-'
    elif marks >= 45: return 'D+'
    elif marks >= 40: return 'D'
    else: return 'F'

def get_student_performance(student_id):
    """Get comprehensive academic performance data for a student"""
    grades = Grade.query.filter_by(student_id=student_id).all()
    
    performance = []
    for grade in grades:
        course = Course.query.get(grade.course_id)
        if course:
            performance.append({
                'course_name': course.course_name,
                'credit_hours': course.credit_hours,
                'marks': grade.marks,
                'grade': grade.grade
            })
    
    # Calculate GPA
    grade_points_map = {
        'A+': 4.0, 'A': 4.0, 'A-': 3.7, 'B+': 3.3, 'B': 3.0, 'B-': 2.7,
        'C+': 2.3, 'C': 2.0, 'C-': 1.7, 'D+': 1.3, 'D': 1.0, 'F': 0.0
    }
    
    total_grade_points = total_credits = 0
    for p in performance:
        grade_points = grade_points_map.get(p['grade'], 0.0)
        total_grade_points += grade_points * p['credit_hours']
        total_credits += p['credit_hours']
    
    gpa = total_grade_points / total_credits if total_credits > 0 else 0
    
    return {'performance': performance, 'gpa': round(gpa, 2)}

def get_attendance_summary(student_id=None, course_id=None):
    """Get attendance summary statistics"""
    query = Attendance.query
    if student_id: query = query.filter_by(student_id=student_id)
    if course_id: query = query.filter_by(course_id=course_id)
    
    attendances = query.all()
    present_count = sum(1 for a in attendances if a.status == 'present')
    absent_count = sum(1 for a in attendances if a.status == 'absent')
    late_count = sum(1 for a in attendances if a.status == 'late')
    total_classes = len(attendances)
    attendance_rate = (present_count / total_classes * 100) if total_classes > 0 else 0
    
    return {
        'present_count': present_count,
        'absent_count': absent_count,
        'late_count': late_count,
        'total_classes': total_classes,
        'attendance_rate': round(attendance_rate, 2)
    }

def get_student_courses(student_id):
    """Get all courses a student is enrolled in"""
    enrollments = Enrollment.query.filter_by(student_id=student_id).all()
    courses = []
    for enrollment in enrollments:
        course = Course.query.get(enrollment.course_id)
        if course:
            courses.append({
                'course_id': course.course_id,
                'course_name': course.course_name,
                'credit_hours': course.credit_hours,
                'enrollment_date': enrollment.enrollment_date
            })
    return courses

def get_course_enrollments(course_id):
    """Get all students enrolled in a course"""
    enrollments = Enrollment.query.filter_by(course_id=course_id).all()
    students = []
    for enrollment in enrollments:
        student = Student.query.get(enrollment.student_id)
        if student:
            students.append({
                'student_id': student.student_id,
                'name': student.name,
                'enrollment_date': enrollment.enrollment_date
            })
    return students

def check_and_award_achievements(student_id):
    """Check if student has earned any new achievements and award them"""
    from app import db
    
    achievements = Achievement.query.all()
    student_achievements = StudentAchievement.query.filter_by(student_id=student_id).all()
    earned_achievement_ids = [sa.achievement_id for sa in student_achievements]
    
    performance = get_student_performance(student_id)
    attendance = get_attendance_summary(student_id=student_id)
    courses_count = Enrollment.query.filter_by(student_id=student_id).count()
    
    newly_awarded = []
    
    for achievement in achievements:
        if achievement.achievement_id in earned_achievement_ids:
            continue
            
        criteria_met = False
        
        if achievement.criteria_type == 'gpa':
            criteria_met = performance['gpa'] >= achievement.criteria_value
        elif achievement.criteria_type == 'attendance_rate':
            criteria_met = attendance['attendance_rate'] >= achievement.criteria_value
        elif achievement.criteria_type == 'courses_enrolled':
            criteria_met = courses_count >= int(achievement.criteria_value)
        elif achievement.criteria_type == 'perfect_grade':
            grades = Grade.query.filter_by(student_id=student_id).all()
            perfect_grades = [g for g in grades if g.grade == 'A+']
            criteria_met = len(perfect_grades) >= int(achievement.criteria_value)
        
        if criteria_met:
            new_achievement = StudentAchievement(
                student_id=student_id,
                achievement_id=achievement.achievement_id,
                date_achieved=datetime.now()
            )
            db.session.add(new_achievement)
            newly_awarded.append(achievement)
    
    if newly_awarded:
        db.session.commit()
    
    return newly_awarded

def get_student_achievements(student_id):
    """Get all achievements earned by a student"""
    student_achievements = StudentAchievement.query.filter_by(student_id=student_id).all()
    
    achievements_data = []
    total_points = 0
    
    for sa in student_achievements:
        achievement = Achievement.query.get(sa.achievement_id)
        if achievement:
            achievements_data.append({
                'id': achievement.achievement_id,
                'title': achievement.title,
                'description': achievement.description,
                'badge_icon': achievement.badge_icon,
                'badge_color': achievement.badge_color,
                'points': achievement.points,
                'category': achievement.category,
                'date_achieved': sa.date_achieved
            })
            total_points += achievement.points
    
    achievements_data.sort(key=lambda x: x['date_achieved'], reverse=True)
    
    return {
        'achievements': achievements_data,
        'total_points': total_points,
        'count': len(achievements_data)
    }

def get_leaderboard():
    """Get student leaderboard based on achievement points"""
    students = Student.query.all()
    leaderboard = []
    
    for student in students:
        achievements = get_student_achievements(student.student_id)
        leaderboard.append({
            'student_id': student.student_id,
            'name': student.name,
            'points': achievements['total_points'],
            'achievements_count': achievements['count']
        })
    
    leaderboard.sort(key=lambda x: x['points'], reverse=True)
    
    for i, entry in enumerate(leaderboard):
        entry['rank'] = i + 1
    
    return leaderboard
