CREATE OR REPLACE FUNCTION potencia (
    base IN NUMBER,
    expoente IN NUMBER
)RETURN NUMBER
IS
    v_resultado NUMBER := 1;
BEGIN
    FOR num IN 1 .. expoente LOOP
        v_resultado := base * v_resultado;
    END LOOP;
    
    RETURN v_resultado;
END;

SELECT potencia(12,3) FROM dual;

DECLARE
    v_estoque NUMBER := 12;
BEGIN
    IF v_estoque >= 10 THEN
        DBMS_OUTPUT.PUT_LINE('Disponível');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Reposição Necessária');
    END IF;
END;

//BAH, ESSA DEMOROU
DECLARE
    v_tentativas NUMBER := 1;
BEGIN
    LOOP
        IF v_tentativas = 3 THEN 
            DBMS_OUTPUT.PUT_LINE('Limite exedido');
            EXIT;
        END IF;
        DBMS_OUTPUT.PUT_LINE('Tentativa: ' || v_tentativas);
        v_tentativas := v_tentativas + 1;
    END LOOP;
END;

CREATE OR REPLACE PROCEDURE descontos (
    preco NUMBER   
)IS
    v_desconto NUMBER := 0;
    v_novopreco NUMBER := 0;
BEGIN 
    FOR qnt IN 3 .. 110 LOOP
        IF qnt < 5 THEN
            DBMS_OUTPUT.PUT_LINE('Q: '||qnt||' Desconto: 0% ' || 'Valor: ' || preco);
            CONTINUE;
        ELSIF qnt > 99 THEN
            v_novopreco := preco - (preco * 20/100);
            DBMS_OUTPUT.PUT_LINE('Q: '||qnt||'Desconto: 20% ' || 'Valor: ' || v_novopreco);
            CONTINUE;
        END IF;
        
        IF MOD(qnt, 5) = 0 THEN
            v_desconto := qnt / 5;
            v_novopreco := preco - (preco * v_desconto) / 100;
            DBMS_OUTPUT.PUT_LINE('Q: '||qnt||' Desconto: ' || v_desconto || '% ; ' || 'Valor: ' || v_novopreco);
        ELSE 
            DBMS_OUTPUT.PUT_LINE('Q: '||qnt||' Desconto: ' || v_desconto || '% ; ' || 'Valor: ' || v_novopreco);
        END IF;
        
    END LOOP;
END;

BEGIN 
    descontos(100);
END;

CREATE OR REPLACE PROCEDURE fatorial (
    num1 NUMBER    
)IS
    result NUMBER;
    primeiro BOOLEAN := TRUE;
BEGIN   
    FOR i IN 1 .. num1 LOOP
        IF primeiro = TRUE THEN 
            result := num1 * num1;
            primeiro := FALSE;
            CONTINUE;
        END IF;
        result := num1 * result;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE(num1 || '! = ' || result);
END;

BEGIN
    fatorial(7);
END;

