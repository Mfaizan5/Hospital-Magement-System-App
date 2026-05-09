import streamlit as st
from db_connection import execute_query, execute_dml
import pandas as pd

st.header('Doctor Management')

# Filter by department
try:
    depts = execute_query('SELECT id, name FROM Department ORDER BY name')
    dept_map = {str(d['id']): d['name'] for d in depts} if depts else {}
    sel_dept = st.selectbox('Filter by Department', options=['All'] + list(dept_map.keys()), format_func=lambda x: 'All' if x=='All' else dept_map[x])
    if sel_dept == 'All':
        docs = execute_query('SELECT * FROM Doctor ORDER BY last_name')
    else:
        docs = execute_query('SELECT * FROM Doctor WHERE department_id = %s ORDER BY last_name', (sel_dept,))
    if docs:
        df = pd.DataFrame(docs)
        # Add appointment count inline
        counts = execute_query('SELECT doctor_id, COUNT(*) AS cnt FROM Appointment GROUP BY doctor_id')
        cnt_map = {c['doctor_id']: c['cnt'] for c in counts} if counts else {}
        df['appointment_count'] = df['id'].map(lambda x: cnt_map.get(x,0))
        st.dataframe(df)
    else:
        st.warning('No doctors found for selected department.')
except Exception as e:
    st.error(f'Error loading doctors: {e}')

st.markdown('---')

# Add Doctor
st.subheader('Add Doctor')
with st.form('add_doctor'):
    fn = st.text_input('First name')
    ln = st.text_input('Last name')
    license_no = st.text_input('License number')
    email = st.text_input('Email')
    phone = st.text_input('Phone')
    spec = st.text_input('Specialization')
    dept_choice = st.selectbox('Department', options=list(dept_map.keys()), format_func=lambda x: dept_map[x]) if dept_map else st.text_input('Department ID')
    hire_date = st.date_input('Hire date')
    salary = st.number_input('Salary', min_value=0.0, step=1000.0)
    submitted = st.form_submit_button('Add')
    if submitted:
        if not fn or not ln or not license_no or not spec:
            st.error('Please fill required fields.')
        else:
            try:
                with st.spinner('Adding doctor...'):
                    execute_dml('INSERT INTO Doctor (first_name,last_name,license_number,email,phone,specialization,department_id,hire_date,salary) VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s)', (fn,ln,license_no,email,phone,spec,dept_choice,hire_date.isoformat(),salary))
                    st.success('Doctor added successfully!')
            except Exception as e:
                st.error(f'Error adding doctor: {e}')

st.markdown('---')

# Update Doctor
st.subheader('Update Doctor')
try:
    all_docs = execute_query('SELECT id, CONCAT(first_name, " ", last_name) AS name FROM Doctor ORDER BY last_name')
    if all_docs:
        opts = {str(d['id']): d['name'] for d in all_docs}
        sel = st.selectbox('Select doctor', options=list(opts.keys()), format_func=lambda x: opts[x])
        if sel:
            rec = execute_query('SELECT * FROM Doctor WHERE id = %s', (sel,))[0]
            with st.form('update_doctor'):
                fn2 = st.text_input('First name', value=rec['first_name'])
                ln2 = st.text_input('Last name', value=rec['last_name'])
                license2 = st.text_input('License number', value=rec['license_number'])
                email2 = st.text_input('Email', value=rec.get('email',''))
                phone2 = st.text_input('Phone', value=rec.get('phone',''))
                spec2 = st.text_input('Specialization', value=rec.get('specialization',''))
                dept2 = st.selectbox('Department', options=list(dept_map.keys()), index=list(dept_map.keys()).index(str(rec['department_id']))) if dept_map else st.text_input('Department ID', value=str(rec['department_id']))
                hire2 = st.date_input('Hire date', value=rec['hire_date'])
                sal2 = st.number_input('Salary', min_value=0.0, value=float(rec.get('salary',0.0)))
                submitted2 = st.form_submit_button('Update')
                if submitted2:
                    try:
                        with st.spinner('Updating doctor...'):
                            execute_dml('UPDATE Doctor SET first_name=%s,last_name=%s,license_number=%s,email=%s,phone=%s,specialization=%s,department_id=%s,hire_date=%s,salary=%s WHERE id=%s', (fn2,ln2,license2,email2,phone2,spec2,dept2,hire2.isoformat(),sal2,sel))
                            st.success('Doctor updated.')
                    except Exception as e:
                        st.error(f'Error updating doctor: {e}')
    else:
        st.info('No doctors available.')
except Exception as e:
    st.error(f'Error preparing doctor update: {e}')

st.markdown('---')

# Delete Doctor
st.subheader('Delete Doctor')
try:
    docs_del = execute_query('SELECT id, CONCAT(first_name, " ", last_name) AS name FROM Doctor ORDER BY last_name')
    if docs_del:
        opts2 = {str(d['id']): d['name'] for d in docs_del}
        sel_del = st.selectbox('Select doctor to delete', options=list(opts2.keys()), format_func=lambda x: opts2[x])
        confirm = st.checkbox('Confirm deletion')
        if st.button('Delete') and confirm:
            try:
                with st.spinner('Deleting doctor...'):
                    execute_dml('DELETE FROM Doctor WHERE id = %s', (sel_del,))
                    st.success('Doctor deleted.')
            except Exception as e:
                st.error(f'Error deleting doctor: {e}')
    else:
        st.info('No doctors to delete.')
except Exception as e:
    st.error(f'Error preparing delete: {e}')
