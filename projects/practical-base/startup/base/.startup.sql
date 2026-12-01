CONNECT practicalplsql/practicalplsql@//localhost:1521/FREEPDB1
SET SERVEROUTPUT ON
DECLARE
  PROCEDURE check_feature (p_name IN VARCHAR2, p_query IN VARCHAR2) IS
    l_count NUMBER;
  BEGIN
    EXECUTE IMMEDIATE p_query INTO l_count;
    DBMS_OUTPUT.PUT_LINE('FEATURE [' || p_name || ']: ' ||
      CASE WHEN l_count > 0 THEN 'implemented' ELSE 'NOT implemented' END);
  EXCEPTION
    WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('FEATURE [' || p_name || ']: NOT implemented');
  END;
BEGIN
  check_feature('employees table', 'SELECT COUNT(*) FROM user_tables WHERE table_name = ''EMPLOYEES''');
  check_feature('sample data', 'SELECT COUNT(*) FROM employees');
  check_feature('employee_api package', 'SELECT COUNT(*) FROM user_objects WHERE object_name = ''EMPLOYEE_API'' AND status = ''VALID''');
END;
/
