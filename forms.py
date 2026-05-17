from flask_wtf import FlaskForm
from wtforms import StringField, DateField, TextAreaField, SubmitField, IntegerField, SelectField, FloatField
from wtforms.validators import DataRequired, Length, NumberRange, ValidationError
from datetime import datetime

class StudentForm(FlaskForm):
    name = StringField('Full Name', validators=[DataRequired(), Length(min=2, max=100)])
    dob = DateField('Date of Birth', validators=[DataRequired()])
    contact = StringField('Contact Number', validators=[DataRequired(), Length(min=5, max=50)])
    address = TextAreaField('Address', validators=[DataRequired(), Length(min=5, max=200)])
    submit = SubmitField('Submit')
    
    def validate_dob(self, field):
        if field.data > datetime.now().date():
            raise ValidationError('Date of birth cannot be in the future.')

class CourseForm(FlaskForm):
    course_name = StringField('Course Name', validators=[DataRequired(), Length(min=2, max=100)])
    credit_hours = IntegerField('Credit Hours', validators=[DataRequired(), NumberRange(min=1, max=10)])
    submit = SubmitField('Submit')

class EnrollmentForm(FlaskForm):
    student_id = SelectField('Student', coerce=int, validators=[DataRequired()])
    course_id = SelectField('Course', coerce=int, validators=[DataRequired()])
    enrollment_date = DateField('Enrollment Date', validators=[DataRequired()])
    submit = SubmitField('Enroll')

class GradeForm(FlaskForm):
    student_id = SelectField('Student', coerce=int, validators=[DataRequired()])
    course_id = SelectField('Course', coerce=int, validators=[DataRequired()])
    marks = FloatField('Marks', validators=[DataRequired(), NumberRange(min=0, max=100)])
    grade = SelectField('Grade', choices=[
        ('A+', 'A+'), ('A', 'A'), ('A-', 'A-'),
        ('B+', 'B+'), ('B', 'B'), ('B-', 'B-'),
        ('C+', 'C+'), ('C', 'C'), ('C-', 'C-'),
        ('D+', 'D+'), ('D', 'D'), ('F', 'F')
    ], validators=[DataRequired()])
    submit = SubmitField('Submit')

class AttendanceForm(FlaskForm):
    student_id = SelectField('Student', coerce=int, validators=[DataRequired()])
    course_id = SelectField('Course', coerce=int, validators=[DataRequired()])
    date = DateField('Date', validators=[DataRequired()])
    status = SelectField('Status', choices=[
        ('present', 'Present'),
        ('absent', 'Absent'),
        ('late', 'Late')
    ], validators=[DataRequired()])
    submit = SubmitField('Submit')
    
    def validate_date(self, field):
        if field.data > datetime.now().date():
            raise ValidationError('Attendance date cannot be in the future.')

class ReportFilterForm(FlaskForm):
    student_id = SelectField('Student', coerce=int, validators=[DataRequired()])
    submit = SubmitField('Generate Report')

class AttendanceReportForm(FlaskForm):
    course_id = SelectField('Course', coerce=int, validators=[DataRequired()])
    submit = SubmitField('Generate Report')

class AchievementForm(FlaskForm):
    title = StringField('Achievement Title', validators=[DataRequired(), Length(min=3, max=100)])
    description = TextAreaField('Description', validators=[DataRequired(), Length(min=5, max=255)])
    badge_icon = StringField('Badge Icon (Font Awesome class)', validators=[DataRequired()])
    badge_color = StringField('Badge Color', validators=[DataRequired()])
    points = IntegerField('Points', validators=[DataRequired(), NumberRange(min=1, max=100)])
    category = SelectField('Category', choices=[
        ('academic', 'Academic'),
        ('attendance', 'Attendance'),
        ('enrollment', 'Enrollment'),
        ('special', 'Special')
    ], validators=[DataRequired()])
    criteria_type = SelectField('Criteria Type', choices=[
        ('gpa', 'GPA'),
        ('attendance_rate', 'Attendance Rate'),
        ('courses_enrolled', 'Courses Enrolled'),
        ('perfect_grade', 'Perfect Grades'),
        ('consecutive_attendance', 'Consecutive Attendance')
    ], validators=[DataRequired()])
    criteria_value = FloatField('Criteria Value', validators=[DataRequired()])
    submit = SubmitField('Create Achievement')
