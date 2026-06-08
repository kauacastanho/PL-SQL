CREATE OR REPLACE TYPE parcela_obj AS OBJECT (
    numero NUMBER,
    valor  NUMBER
);

CREATE OR REPLACE TYPE parcelas_tab AS TABLE OF parcela_obj;

CREATE OR REPLACE FUNCTION gerar_parcelas (
    p_valor NUMBER,
    p_qtd_parcelas NUMBER
)RETURN parcelas_tab PIPELINED
IS
    v_parcela NUMBER;
BEGIN
    v_parcela := p_valor / p_qtd_parcelas;
    FOR num IN 1 .. p_qtd_parcelas LOOP
            
        PIPE ROW(parcela_obj(num, v_parcela));
    END LOOP;
    RETURN; 
END;

SELECT * FROM TABLE(gerar_parcelas(133,12));

