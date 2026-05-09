import streamlit as st
from db_connection import execute_query, execute_dml
import pandas as pd
from datetime import datetime

st.header('Appointment Management')

# Date range filter
st.subheader('View Appointments')
try:
    col1, col2 = st.columns(2)
    with col1:
        start = st.date_input('Start date', value=datetime(2026,1,1).date())
    with col2:
        end = st.date_input('End date', value=datetime.now().date())
    if st.button('Filter'):
        try:
            with st.spinner('Loading appointments...'):
                rows = execute_query('SELECT * FROM vw_appointment_summary WHERE appointment_date BETWEEN %s AND %s ORDER BY appointment_date', (start.isoformat(), end.isoformat() + ' 23:59:59'))
                if rows:
                    st.dataframe(pd.DataFrame(rows))
                else:
                    st.warning('No appointments in range.')
        except Exception as e:
            st.error(f'Error filtering appointments: {e}')
    else:
        # show recent appointments
        rows = execute_query('SELECT * FROM vw_appointment_summary ORDER BY appointment_date DESC LIMIT 50')
        if rows:
            st.dataframe(pd.DataFrame(rows))
        else:
            st.info('No appointments available.')
except Exception as e:
    st.error(f'Error loading appointments: {e}')

st.markdown('---')

# Add appointment
st.subheader('Add Appointment')
try:
    patients = execute_query('SELECT id, CONCAT(first_name, " ", last_name) AS name FROM Patient ORDER BY last_name')
    doctors = execute_query('SELECT id, CONCAT(first_name, " ", last_name) AS name FROM Doctor ORDER BY last_name')
    patient_map = {str(p['id']): p['name'] for p in patients} if patients else {}
    doctor_map = {str(d['id']): d['name'] for d in doctors} if doctors else {}
    with st.form('add_appointment'):
        pid = st.selectbox('Patient', options=list(patient_map.keys()), format_func=lambda x: patient_map[x]) if patient_map else st.text_input('Patient ID')
        did = st.selectbox('Doctor', options=list(doctor_map.keys()), format_func=lambda x: doctor_map[x]) if doctor_map else st.text_input('Doctor ID')
        appt_dt = st.datetime_input('Appointment date & time', value=datetime.now())
        status = st.selectbox('Status', ['Scheduled','Completed','Cancelled','No-Show'])
        reason = st.text_input('Reason')
        notes = st.text_area('Notes')
        submit = st.form_submit_button('Add')
        if submit:
            if not pid or not did:
                st.error('Select patient and doctor.')
            else:
                try:
                    with st.spinner('Adding appointment...'):
                        execute_dml('INSERT INTO Appointment (patient_id,doctor_id,appointment_date,status,reason,notes) VALUES (%s,%s,%s,%s,%s,%s)', (pid,did,appt_dt.strftime('%Y-%m-%d %H:%M:%S'),status,reason,notes))
                        st.success('Appointment added.')
                except Exception as e:
                    st.error(f'Error adding appointment: {e}')
except Exception as e:
    st.error(f'Error preparing add appointment: {e}')

st.markdown('---')

# Update appointment (status)
st.subheader('Update Appointment Status')
try:
    appts = execute_query('SELECT id, CONCAT(patient_name, " - ", doctor_name, " (", appointment_date, ")") AS label FROM vw_appointment_summary ORDER BY appointment_date')
    if appts:
        opts = {str(a['id']): a['label'] for a in appts}
        sel = st.selectbox('Select appointment', options=list(opts.keys()), format_func=lambda x: opts[x])
        rec = execute_query('SELECT * FROM Appointment WHERE id = %s', (sel,))
        if rec:
            cur_status = rec[0]['status']
            new_status = st.selectbox('Status', ['Scheduled','Completed','Cancelled','No-Show'], index=['Scheduled','Completed','Cancelled','No-Show'].index(cur_status))
            if st.button('Update Status'):
                try:
                    with st.spinner('Updating...'):
                        execute_dml('UPDATE Appointment SET status=%s WHERE id=%s', (new_status, sel))
                        st.success('Status updated.')
                except Exception as e:
                    st.error(f'Error updating status: {e}')
    else:
        st.info('No appointments to update.')
except Exception as e:
    st.error(f'Error preparing update: {e}')

st.markdown('---')

# Delete appointment
st.subheader('Delete Appointment')
try:
    appts_del = execute_query('SELECT id, CONCAT(patient_name, " - ", doctor_name, " (", appointment_date, ")") AS label FROM vw_appointment_summary ORDER BY appointment_date')
    if appts_del:
        opts2 = {str(a['id']): a['label'] for a in appts_del}
        sel_del = st.selectbox('Select appointment to delete', options=list(opts2.keys()), format_func=lambda x: opts2[x])
        confirm = st.checkbox('Confirm deletion')
        if st.button('Delete') and confirm:
            try:
                with st.spinner('Deleting appointment...'):
                    execute_dml('DELETE FROM Appointment WHERE id = %s', (sel_del,))
                    st.success('Appointment deleted.')
            except Exception as e:
                st.error(f'Error deleting appointment: {e}')
    else:
        st.info('No appointments to delete.')
except Exception as e:
    st.error(f'Error preparing delete: {e}')
