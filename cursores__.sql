-- Tabela de departamentos
CREATE TABLE departments (
    department_id   NUMBER(4),
    department_name VARCHAR2(50) NOT NULL,

    CONSTRAINT pk_departments
        PRIMARY KEY (department_id)
);

-- Tabela de funcionários
CREATE TABLE employees (
    employee_id   NUMBER(6),
    first_name    VARCHAR2(50) NOT NULL,
    salary        NUMBER(10,2),
    department_id NUMBER(4),

    CONSTRAINT pk_employees
        PRIMARY KEY (employee_id),

    CONSTRAINT fk_emp_dept
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

DECLARE
    CURSOR c_funcionarios IS
        SELECT *
        FROM employees;
    v_funcionario employees%ROWTYPE;
BEGIN
    OPEN c_funcionarios;
    
    LOOP    
        FETCH c_funcionarios INTO v_funcionario;
        EXIT WHEN c_funcionarios%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(
            'Nome: ' || v_funcionario.first_name || 
            '; Salário: ' || v_funcionario.salary
        );
    
    END LOOP;
    
    CLOSE c_funcionarios;
END;







