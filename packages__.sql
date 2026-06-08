CREATE OR REPLACE PACKAGE pkg_banco_memoria AS
    PROCEDURE depositar (valor IN NUMBER);
    PROCEDURE sacar (valor IN NUMBER);
    FUNCTION ver_saldo RETURN VARCHAR2;
END;
/

CREATE OR REPLACE PACKAGE BODY pkg_banco_memoria AS
    saldo NUMBER := 0;
    
    PROCEDURE depositar (
        valor NUMBER 
    )IS
    BEGIN
        IF valor > 0 THEN
            saldo := saldo + valor;
        ELSE
            DBMS_OUTPUT.PUT_LINE('valor inválido');
        END IF;
    END;
    
    PROCEDURE sacar (
        valor IN NUMBER
    )IS
    BEGIN
        IF saldo > 0 AND valor < saldo THEN
            saldo := saldo - valor;
        ELSE 
            DBMS_OUTPUT.PUT_LINE('valor inválido');
        END IF;
    END;
    
    FUNCTION ver_saldo 
    RETURN VARCHAR2
    IS
    BEGIN
        RETURN 'saldo: ' || saldo;
    END;
    
END;
/

BEGIN 
    pkg_banco_memoria.sacar(10);
END;

SELECT pkg_banco_memoria.ver_saldo() FROM dual


CREATE OR REPLACE PACKAGE pkg_datas AS
    FUNCTION ano_atual RETURN NUMBER;
    FUNCTION mes_atual RETURN NUMBER;
    FUNCTION dia_atual RETURN NUMBER;
END;

    
CREATE OR REPLACE PACKAGE BODY pkg_datas AS
    FUNCTION ano_atual 
    RETURN NUMBER IS
        v_ano NUMBER;
    BEGIN
        v_ano := EXTRACT(YEAR FROM SYSDATE);
        RETURN v_ano;
    END;
    
    FUNCTION mes_atual 
    RETURN NUMBER IS
        v_mes NUMBER;
    BEGIN
        v_mes := EXTRACT(MONTH FROM SYSDATE);
        RETURN v_mes;
    END;
    
    FUNCTION dia_atual 
    RETURN NUMBER IS
        v_dia NUMBER;
    BEGIN
        v_dia := EXTRACT(DAY FROM SYSDATE);
        RETURN v_dia;
    END;
END;    
    
SELECT pkg_datas.dia_atual() FROM dual


CREATE OR REPLACE PACKAGE pkg_geometria IS
    FUNCTION area_quadr (lado IN NUMBER) RETURN NUMBER;
    FUNCTION area_ret (lado1 IN NUMBER, lado2 IN NUMBER) RETURN NUMBER;
    FUNCTION area_circ (raio IN NUMBER) RETURN NUMBER;
END;
/

CREATE OR REPLACE PACKAGE BODY pkg_geometria AS
    FUNCTION area_quadr (
        lado NUMBER
    )RETURN NUMBER
    IS
    BEGIN
        RETURN lado * lado;
    END;
    
    FUNCTION area_ret (
        lado1 NUMBER,
        lado2 NUMBER
    )RETURN NUMBER
    IS
    BEGIN
        RETURN lado1 * lado2;
    END;
    
    FUNCTION area_circ (
        raio NUMBER
    )RETURN NUMBER
    IS
    BEGIN
        RETURN 3.14 * POWER(raio, 2);
    END;
END;

SELECT pkg_geometria.area_circ(4) FROM dual