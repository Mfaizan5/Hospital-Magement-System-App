import mysql.connector
from mysql.connector import Error
from typing import List, Dict, Any, Optional

DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "yourpassword",
    "database": "hospital_db"
}


def get_connection():
    """Return a live MySQL connection or raise a clear RuntimeError."""
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        if not conn.is_connected():
            raise RuntimeError("Failed to establish MySQL connection.")
        return conn
    except Error as e:
        raise RuntimeError(f"MySQL connection error: {e}") from e


def execute_query(query: str, params: tuple = None) -> List[Dict[str, Any]]:
    """Execute a SELECT query and return results as a list of dicts.

    Raises RuntimeError on failure.
    """
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute(query, params or ())
        rows = cursor.fetchall()
        return [dict(row) for row in rows] if rows else []
    except Error as e:
        raise RuntimeError(f"Error executing query: {e}") from e
    finally:
        if cursor is not None:
            try:
                cursor.close()
            except Exception:
                pass
        if conn is not None:
            try:
                conn.close()
            except Exception:
                pass


def execute_dml(query: str, params: tuple = None) -> int:
    """Execute INSERT/UPDATE/DELETE. Return rows affected; raise on error."""
    conn = None
    cursor = None
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(query, params or ())
        affected = cursor.rowcount
        conn.commit()
        return affected
    except Error as e:
        if conn is not None:
            try:
                conn.rollback()
            except Exception:
                pass
        raise RuntimeError(f"Error executing DML: {e}") from e
    finally:
        if cursor is not None:
            try:
                cursor.close()
            except Exception:
                pass
        if conn is not None:
            try:
                conn.close()
            except Exception:
                pass
