import streamlit as st
from db_connection import execute_query, execute_dml
import pandas as pd

st.set_page_config(layout='wide')

st.header('Patient Management')

# Search and view
with st.expander('Search Patients'):
    q = st.text_input('Search by name or phone or email')
    if st.button('Search'):
        try:
            with st.spinner('Searching...'):
                term = f"%{q}%"
                results = execute_query("SELECT * FROM Patient WHERE CONCAT(first_name,' ',last_name) LIKE %s OR phone LIKE %s OR email LIKE %s ORDER BY last_name", (term, term, term))
                if results:
                    st.dataframe(pd.DataFrame(results))
                else:
                    st.warning('No records found.')
        except Exception as e:
            st.error(f'Error searching patients: {e}')

# View all with pagination
st.subheader('All Patients')
try:
    patients = execute_query('SELECT * FROM Patient ORDER BY last_name, first_name')
    if not patients:
        st.warning('No patients found.')
    else:
        df = pd.DataFrame(patients)
        page_size = st.number_input('Rows per page', min_value=5, max_value=50, value=10)
        total_pages = (len(df) - 1) // page_size + 1
        page = st.number_input('Page', min_value=1, max_value=total_pages, value=1)
        start = (page - 1) * page_size
        st.dataframe(df.iloc[start:start + page_size])
except Exception as e:
    st.error(f'Error loading patients: {e}')

st.markdown('---')

# Add patient
st.subheader('Add Patient')
with st.form('add_patient'):
    fn = st.text_input('First name')
    ln = st.text_input('Last name')
    dob = st.date_input('Date of birth')
    gender = st.selectbox('Gender', ['Male', 'Female', 'Other'])
    phone = st.text_input('Phone')
    email = st.text_input('Email')
    address = st.text_area('Address')
    emergency = st.text_input('Emergency contact')
    submitted = st.form_submit_button('Add')
    if submitted:
        if not fn or not ln:
            st.error('First and last name are required.')
        else:
            try:
                with st.spinner('Adding patient...'):
                    query = "INSERT INTO Patient (first_name,last_name,dob,gender,phone,email,address,emergency_contact) VALUES (%s,%s,%s,%s,%s,%s,%s,%s)"
                    execute_dml(query, (fn, ln, dob.isoformat(), gender, phone, email, address, emergency))
                    st.success('Record added successfully!')
            except Exception as e:
                st.error(f'Error adding patient: {e}')

st.markdown('---')

# Update patient
st.subheader('Update Patient')
try:
    patient_choices = execute_query('SELECT id, CONCAT(first_name, " ", last_name) AS name FROM Patient ORDER BY last_name')
    if patient_choices:
        options = {str(r['id']): r['name'] for r in patient_choices}
        sel = st.selectbox('Select patient', options=list(options.keys()), format_func=lambda x: options[x])
        if sel:
            record = execute_query('SELECT * FROM Patient WHERE id = %s', (sel,))
            if record:
                rec = record[0]
                with st.form('update_patient'):
                    fn2 = st.text_input('First name', value=rec['first_name'])
                    ln2 = st.text_input('Last name', value=rec['last_name'])
                    dob2 = st.date_input('Date of birth', value=rec['dob'])
                    gender2 = st.selectbox('Gender', ['Male', 'Female', 'Other'], index=['Male','Female','Other'].index(rec['gender']))
                    phone2 = st.text_input('Phone', value=rec.get('phone',''))
                    email2 = st.text_input('Email', value=rec.get('email',''))
                    address2 = st.text_area('Address', value=rec.get('address',''))
                    emergency2 = st.text_input('Emergency contact', value=rec.get('emergency_contact',''))
                    submitted2 = st.form_submit_button('Update')
                    if submitted2:
                        try:
                            with st.spinner('Updating...'):
                                update_q = "UPDATE Patient SET first_name=%s,last_name=%s,dob=%s,gender=%s,phone=%s,email=%s,address=%s,emergency_contact=%s WHERE id=%s"
                                execute_dml(update_q, (fn2, ln2, dob2.isoformat(), gender2, phone2, email2, address2, emergency2, sel))
                                st.success('Record updated successfully!')
                        except Exception as e:
                            st.error(f'Error updating patient: {e}')
            else:
                st.warning('Selected patient not found.')
    else:
        st.info('No patients to update.')
except Exception as e:
    st.error(f'Error preparing update: {e}')

st.markdown('---')

# Delete patient
st.subheader('Delete Patient')
try:
    choices = execute_query('SELECT id, CONCAT(first_name, " ", last_name) AS name FROM Patient ORDER BY last_name')
    if choices:
        opts = {str(r['id']): r['name'] for r in choices}
        sel_del = st.selectbox('Select patient to delete', options=list(opts.keys()), format_func=lambda x: opts[x])
        confirm = st.checkbox('Confirm deletion')
        if st.button('Delete') and confirm:
            try:
                with st.spinner('Deleting...'):
                    execute_dml('DELETE FROM Patient WHERE id = %s', (sel_del,))
                    st.success('Patient deleted.')
            except Exception as e:
                st.error(f'Error deleting patient: {e}')
    else:
        st.info('No patients to delete.')
except Exception as e:
    st.error(f'Error preparing delete: {e}')
