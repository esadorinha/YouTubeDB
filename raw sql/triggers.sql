
-- GATILHOS (garantem certas atualizações automáticas):


-- Procedimento armazenado de atualização de faturamento:
CREATE OR REPLACE PROCEDURE update_faturamento_proc(canal_id varchar(20), valor money)
LANGUAGE plpgsql AS $$
BEGIN
    -- Atualiza o faturamento do criador, tirando os 10% que vão para a plataforma
    UPDATE criadores
    SET faturamento = faturamento + (valor * 0.90)
    WHERE idCanal = canal_id;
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