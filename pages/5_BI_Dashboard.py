import streamlit as st
from db_connection import execute_query
import pandas as pd
import plotly.express as px
from datetime import datetime

st.header('BI Dashboard')

# Metrics
try:
    total_patients = execute_query('SELECT COUNT(*) AS cnt FROM Patient')[0]['cnt'] if execute_query('SELECT COUNT(*) AS cnt FROM Patient') else 0
    total_doctors = execute_query('SELECT COUNT(*) AS cnt FROM Doctor')[0]['cnt'] if execute_query('SELECT COUNT(*) AS cnt FROM Doctor') else 0
    total_appointments = execute_query('SELECT COUNT(*) AS cnt FROM Appointment')[0]['cnt'] if execute_query('SELECT COUNT(*) AS cnt FROM Appointment') else 0
    total_prescriptions = execute_query('SELECT COUNT(*) AS cnt FROM Prescription')[0]['cnt'] if execute_query('SELECT COUNT(*) AS cnt FROM Prescription') else 0

    c1, c2, c3, c4 = st.columns(4)
    c1.metric('Total Patients', total_patients)
    c2.metric('Total Doctors', total_doctors)
    c3.metric('Total Appointments', total_appointments)
    c4.metric('Prescriptions Issued', total_prescriptions)
except Exception as e:
    st.error(f'Error loading metrics: {e}')

st.markdown('---')

# Layout: 2-column grid for charts
col_a, col_b = st.columns(2)

# 1 Appointments per Department
with col_a:
    try:
        rows = execute_query('SELECT dept.name AS department, COUNT(a.id) AS count FROM Appointment a JOIN Doctor d ON a.doctor_id=d.id JOIN Department dept ON d.department_id=dept.id GROUP BY dept.name')
        if rows:
            df = pd.DataFrame(rows)
            fig = px.bar(df, x='department', y='count', title='Appointments per Department', labels={'count':'Appointments','department':'Department'}, color='department')
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info('No data for Appointments per Department')
    except Exception as e:
        st.error(f'Error chart 1: {e}')

# 2 Top 5 Busiest Doctors
with col_b:
    try:
        rows = execute_query('SELECT d.id, CONCAT(d.first_name, " ", d.last_name) AS doctor, dt.appointment_count FROM (SELECT doctor_id, COUNT(*) AS appointment_count FROM Appointment GROUP BY doctor_id) dt JOIN Doctor d ON d.id=dt.doctor_id ORDER BY dt.appointment_count DESC LIMIT 5')
        if rows:
            df = pd.DataFrame(rows)
            fig = px.bar(df, x='appointment_count', y='doctor', orientation='h', title='Top 5 Busiest Doctors', labels={'appointment_count':'Appointments','doctor':'Doctor'}, color='doctor')
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info('No data for Top Doctors')
    except Exception as e:
        st.error(f'Error chart 2: {e}')

# 3 Patient Age Distribution
with col_a:
    try:
        rows = execute_query('SELECT id, dob FROM Patient')
        if rows:
            df = pd.DataFrame(rows)
            df['age'] = df['dob'].apply(lambda d: (datetime.now().date() - d).days // 365)
            fig = px.histogram(df, x='age', nbins=10, title='Patient Age Distribution', labels={'age':'Age'})
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info('No patient data for age distribution')
    except Exception as e:
        st.error(f'Error chart 3: {e}')

# 4 Most Prescribed Medicines
with col_b:
    try:
        rows = execute_query('SELECT m.name AS medicine, COUNT(pm.id) AS times FROM PrescriptionMedicine pm JOIN Medicine m ON pm.medicine_id=m.id GROUP BY m.name ORDER BY times DESC LIMIT 10')
        if rows:
            df = pd.DataFrame(rows)
            fig = px.pie(df, names='medicine', values='times', title='Most Prescribed Medicines')
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info('No prescription medicine data')
    except Exception as e:
        st.error(f'Error chart 4: {e}')

# 5 Monthly Appointment Trend
with col_a:
    try:
        rows = execute_query("SELECT DATE_FORMAT(appointment_date, '%Y-%m') AS month, COUNT(*) AS cnt FROM Appointment GROUP BY month ORDER BY month")
        if rows:
            df = pd.DataFrame(rows)
            fig = px.line(df, x='month', y='cnt', title='Monthly Appointment Trend', labels={'cnt':'Appointments','month':'Month'})
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info('No appointment trend data')
    except Exception as e:
        st.error(f'Error chart 5: {e}')

# 6 Appointment Status Breakdown
with col_b:
    try:
        rows = execute_query('SELECT status, COUNT(*) AS cnt FROM Appointment GROUP BY status')
        if rows:
            df = pd.DataFrame(rows)
            fig = px.pie(df, names='status', values='cnt', title='Appointment Status Breakdown', hole=0.4)
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.info('No appointment status data')
    except Exception as e:
        st.error(f'Error chart 6: {e}')
