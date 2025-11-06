
-- gatilho.sql -> projetado para PostgresSQL

-- Este arquivo contém as definições necessárias para executar uma alteração na tabela 'criadores' da base de dados 'youtube', desenvolvida por Isadora Schwaab e José Henrique Silva nas fases 1 e 2 do trabalho prático da disciplina de FDB (INF01145 - UFRGS 2024/02);
-- O procedimento considera que, conforme alterações são feitas nas tabelas 'comentarios' e 'mensagens', tipos de 'interacoes', o canal pode receber doações, que devem ser acrescidas ao valor total de faturamento do canal se este for do tipo criador de conteúdo (se consta na tabela 'criadores'). Ou seja, o procedimento altera o atributo 'faturamento' da tabela 'criadores' conforme são feitas inserções nas relações 'comentarios' e 'mensagens';
-- Também consideramos que 10% do valor doado é retido pela plataforma, de modo que apenas uma parte da doacoa deverá ser adicionada ao faturamento total.

-- As definições incluem:
-- 1 procedimento armazenado "update_faturamento_proc", que executa a transformação na tabela 'criadores';
-- 2 funções armazenadas (1 para gerenciar inserções em 'comentarios' e a outra em 'mensagens'), que chamam "update_faturamento_proc";
-- 2 gatilhos, que chamam as funções armazenadas.



-- Procedimento armazenado de atualização de faturamento:
CREATE OR REPLACE PROCEDURE update_faturamento_proc(canal_id varchar(20), valor money)
LANGUAGE plpgsql AS $$
BEGIN
    -- Atualiza o faturamento do criador, tirando os 10% que vão para a plataforma
    UPDATE criadores
    SET faturamento = faturamento + (valor * 0.90)
    WHERE idCanal = canal_id;

    COMMIT;
END;
$$;


-- Atualização do faturamento por doação em comentário:
create or replace function update_faturamento_comentario()
returns trigger
language plpgsql as $$
declare
    valorDoado money;
    canal varchar(20);
begin
    -- Salva o valor doado na interação 
    select doacao into valorDoado from interacoes where codInteracao=NEW.codInteracao;
    -- Se o comentário não for uma resposta e contiver uma doação, 
    if coalesce(valorDoado::numeric) <> 0 and NEW.referenciaPub IS NOT NULL then
        -- Salva o canal autor da publicação
        select idCanal into canal from publicacoes join canais on(autoriaPub=idCanal) where codPub=NEW.referenciaPub;
        -- Se o canal for um criador de conteúdo,
        if (select count(*) from canais natural join criadores where idCanal = canal) = 1 then
            -- Chama o procedimento de atualização
            call update_faturamento_proc(canal, valorDoado);
        end if; 
    end if;

    return NULL;
end;
$$;

create trigger trigger_update_faturamento_comentario
after insert on comentarios
for each row execute procedure update_faturamento_comentario();


-- Atualização do faturamento por doação em mensagem em live:
create or replace function update_faturamento_mensagem()
returns trigger
language plpgsql as $$
declare
    valorDoado money;
    canal varchar(20);
begin
    -- Salva o valor doado na interação 
    select doacao into valorDoado from interacoes where codInteracao=NEW.codInteracao;
    -- Se a mensagem contiver uma doação, 
    if coalesce(valorDoado::numeric) <> 0 then
        -- Salva o canal autor da publicação
        select idCanal into canal from publicacoes join canais on(autoriaPub=idCanal) where codPub=NEW.referenciaLive;
        -- Se o canal for um criador de conteúdo,
        if (select count(*) from canais natural join criadores where idCanal = canal) = 1 then
			-- Chama o procedimento de atualização
            call update_faturamento_proc(canal, valorDoado);
        end if; 
    end if;

    return NULL;
end;
$$;

create trigger trigger_update_faturamento_mensagem
after insert on mensagens
for each row execute function update_faturamento_mensagem();
