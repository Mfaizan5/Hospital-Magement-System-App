import streamlit as st
from db_connection import execute_query, execute_dml
import pandas as pd
from datetime import date

st.header('Prescription Management')

# View prescriptions per appointment
try:
    appts = execute_query('SELECT id, CONCAT(patient_name, " - ", doctor_name, " (", appointment_date, ")") AS label FROM vw_appointment_summary ORDER BY appointment_date')
    appt_map = {str(a['id']): a['label'] for a in appts} if appts else {}
    sel = st.selectbox('Select appointment to view prescriptions', options=list(appt_map.keys()), format_func=lambda x: appt_map[x]) if appt_map else None
    if sel:
        pres = execute_query('SELECT * FROM Prescription WHERE appointment_id = %s', (sel,))
        if pres:
            df = pd.DataFrame(pres)
            st.dataframe(df)
            # show detailed medicines
            for p in pres:
                meds = execute_query('SELECT m.name, pm.dosage, pm.quantity, pm.instructions FROM PrescriptionMedicine pm JOIN Medicine m ON m.id = pm.medicine_id WHERE pm.prescription_id = %s', (p['id'],))
                if meds:
                    st.write(f"Prescription {p['id']} medicines:")
                    st.table(pd.DataFrame(meds))
        else:
            st.info('No prescriptions for this appointment.')
except Exception as e:
    st.error(f'Error loading prescriptions: {e}')

st.markdown('---')

# Add prescription
st.subheader('Add Prescription')
try:
    appts2 = execute_query('SELECT id, CONCAT(patient_name, " - ", doctor_name, " (", appointment_date, ")") AS label FROM vw_appointment_summary ORDER BY appointment_date')
    appt_map2 = {str(a['id']): a['label'] for a in appts2} if appts2 else {}
    meds_all = execute_query('SELECT id, name FROM Medicine ORDER BY name')
    med_map = {str(m['id']): m['name'] for m in meds_all} if meds_all else {}

    with st.form('add_prescription'):
        appt_sel = st.selectbox('Appointment', options=list(appt_map2.keys()), format_func=lambda x: appt_map2[x]) if appt_map2 else st.text_input('Appointment ID')
        issued = st.date_input('Issued date', value=date.today())
        instr = st.text_area('Instructions')
        selected_meds = st.multiselect('Select medicines', options=list(med_map.keys()), format_func=lambda x: med_map[x]) if med_map else []
        # For each selected medicine collect dosage & quantity
        med_details = {}
        for m in selected_meds:
            with st.expander(f"Details for {med_map[m]}"):
                dose = st.text_input(f"Dosage for {med_map[m]}", key=f"dose_{m}")
                qty = st.number_input(f"Quantity for {med_map[m]}", min_value=1, value=1, key=f"qty_{m}")
                med_details[m] = {'dosage': dose, 'quantity': int(qty)}
        submitted = st.form_submit_button('Add Prescription')
        if submitted:
            if not appt_sel:
                st.error('Select appointment.')
            else:
                try:
                    with st.spinner('Adding prescription...'):
                        # insert prescription
                        pid = execute_dml('INSERT INTO Prescription (appointment_id, issued_date, instructions) VALUES (%s,%s,%s)', (appt_sel, issued.isoformat(), instr))
                        # mysql-connector returns affected rows; retrieve last insert id via a follow-up query
                        last = execute_query('SELECT LAST_INSERT_ID() AS id')
                        presc_id = last[0]['id'] if last else None
                        if presc_id and med_details:
                            for mid, info in med_details.items():
                                execute_dml('INSERT INTO PrescriptionMedicine (prescription_id, medicine_id, dosage, quantity, instructions) VALUES (%s,%s,%s,%s,%s)', (presc_id, mid, info['dosage'], info['quantity'], instr))
                        st.success('Prescription added successfully!')
                except Exception as e:
                    st.error(f'Error adding prescription: {e}')
except Exception as e:
    st.error(f'Error preparing prescription form: {e}')
