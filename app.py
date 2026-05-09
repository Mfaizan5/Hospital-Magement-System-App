import streamlit as st
from db_connection import execute_query
from datetime import datetime

st.set_page_config(page_title='Hospital Management System', layout='wide')

st.title('Hospital Management System')

with st.sidebar:
    st.header('Navigation')
    st.write('Use the pages listed below to navigate the app.')
    st.write('Streamlit pages appear automatically in the sidebar under "Pages".')

# Quick stats
try:
    with st.spinner('Loading quick stats...'):
        total_patients = execute_query('SELECT COUNT(*) AS cnt FROM Patient')[0]['cnt'] if execute_query('SELECT COUNT(*) AS cnt FROM Patient') else 0
        total_doctors = execute_query('SELECT COUNT(*) AS cnt FROM Doctor')[0]['cnt'] if execute_query('SELECT COUNT(*) AS cnt FROM Doctor') else 0
        today_str = datetime.now().strftime('%Y-%m-%d')
        total_appointments_today = execute_query(
            "SELECT COUNT(*) AS cnt FROM Appointment WHERE DATE(appointment_date) = %s", (today_str,)
        )
        total_appointments_today = total_appointments_today[0]['cnt'] if total_appointments_today else 0

        col1, col2, col3 = st.columns(3)
        col1.metric('Total Patients', total_patients)
        col2.metric('Total Doctors', total_doctors)
        col3.metric('Appointments Today', total_appointments_today)

        st.markdown('---')
        st.subheader('System Overview')
        st.write('This Hospital Management System demonstrates a full-stack app using MySQL, Python, and Streamlit. Use the Pages sidebar to access Patients, Doctors, Appointments, Prescriptions and the BI Dashboard.')
except Exception as e:
    st.error(f'Error loading stats: {e}')

st.markdown('**Quick Links**')
st.write('- Patients: use the `1_Patients` page')
st.write('- Doctors: use the `2_Doctors` page')
st.write('- Appointments: use the `3_Appointments` page')
st.write('- Prescriptions: use the `4_Prescriptions` page')
st.write('- BI Dashboard: use the `5_BI_Dashboard` page')
