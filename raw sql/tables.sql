-- TABELAS:

-- Tabelas referentes à atributos multivalorados:
drop table if exists tags;
drop table if exists legendas;
drop table if exists imagens;

-- Tabelas referentes à relacionamentos:
drop table if exists inscritos;
drop table if exists membros;
drop table if exists visualizacoes;
drop table if exists bloqueioAnuncio;
drop table if exists curtidaAnuncio;
drop table if exists curtidaPublicacao;
drop table if exists listagemPlaylist;

-- Tabelas referentes à entidades:
drop table if exists anuncios;
drop table if exists comentarios;
drop table if exists mensagens;
drop table if exists lives;
drop table if exists videos;
drop table if exists postsComunidade;
drop table if exists publicacoes;
drop table if exists playlists;
drop table if exists interacoes;
drop table if exists premium;
drop table if exists criadores;
drop table if exists canais;
drop table if exists contas;

-- Tabela referente à entidade 'Anúncio'
create table anuncios (
    codAnuncio char(11) not null,
    link varchar(200) not null,
    caminhoMidia varchar(200) not null,
    nomeEmpresa varchar(50) not null,
    paisEmpresa varchar(50) not null,

    primary key(codAnuncio)
);

-- Tabela referente à entidade 'Conta'
create table contas (
    email varchar(30) not null,
	nomeConta varchar(40) not null,
	senha varchar(40) not null,
	dataNascimento date not null,
	caminhoAvatar varchar(60),

    primary key(email)
);

-- Tabela referente à entidade especializada 'Conta Premium'
create table premium (
    email varchar(30) references contas,
    pagante boolean not null,
    emailPagante varchar(30) references premium,
    plano smallint not null,
    numCartao int,
    dataExpiracao date,

    primary key(email)
);
alter table premium
add constraint planoValido check (plano in (1, 2, 3));

-- Tabela referente à entidade 'Canal'
create table canais (
    idCanal varchar(20) not null,
    nomeCanal varchar(100) not null,
    dataCriacao date not null,
    totalInscritos int not null,
    totalVisualizacoes int not null,
    autoriaCanal varchar(30) not null references contas,
    
    primary key(idCanal)
);

-- Tabela referente à entidade 'Criador de conteúdo'
create table criadores (
    idCanal varchar(20) not null references canais,
    ranking int not null,
    faturamento money not null,

    primary key(idCanal),
    unique (ranking)
);

-- Tabela referente à entidade 'Publicação'
create table publicacoes (
    codPub varchar(11) not null,
    url varchar(200) not null,
    dataPostagem date not null,
    dataAgendamento date,
    privacidade smallint not null,
    alcance int not null,
    tipoPub varchar(5) not null,
    autoriaPub varchar(20) not null references canais,

    primary key(codPub),
    unique(url)
);
alter table publicacoes
add constraint especializacaoPub check (tipoPub in ('video', 'post')),
add constraint privacidadePub check (privacidade in (1, 2, 3, 4));

-- Tabela referente à entidade especializada 'Vídeo'
create table videos (
    codPub varchar(11) not null references publicacoes,
    tituloVideo varchar(50) not null,
    tamanho int not null,
    duracao int not null,
    tipoVideo smallint not null,
    qualidadeMax smallint not null,
    videoCodec varchar(10) not null,
    audioCodec varchar(10) not null,
    caminhoArquivo varchar(200) not null,
    monetizado boolean not null,
    comentarios boolean not null,
    descricao varchar(280),

    primary key(codPub)
);
alter table videos
add constraint tipoVideoValido check (tipoVideo in (1, 2)),
add constraint qualidadeValida check (qualidadeMax in (1, 2, 3, 4, 5, 6));

-- Tabela referente à entidade especializada 'Live'
create table lives (
    codPub varchar(11) not null references videos,
    horaInicio timestamp not null,
    maxEspectadores int not null,
    chat boolean not null,

    primary key(codPub)
);

-- Tabela referente à entidade especializada 'Posts de comunidade'
create table postsComunidade (
    codPub varchar(11) not null references publicacoes,
    conteudo varchar(280) not null,

    primary key(codPub)
);

-- Tabela referente à entidade 'Playlist'
create table playlists (
    codPlay varchar(11) not null,
    tituloPlay varchar(50) not null,
    privacidade smallint not null,
    duracao int not null,
    autoriaPlay varchar(60) not null references canais,

    primary key(codPlay)
);
alter table playlists
add constraint privacidadePlay check (privacidade in (1, 2, 3, 4));

-- Tabela referente à entidade 'Interação'
create table interacoes (
    codInteracao varchar(11) not null,
    conteudo varchar(150) not null,
    horario timestamp not null,
    tipoInteracao varchar(10) not null,
    doacao money,
    autoriaInteracao varchar(60) not null references contas,

    primary key(codInteracao)
);
alter table interacoes 
add constraint tipoInteracaoValido check (tipoInteracao in ('comentario', 'mensagem'));

-- Tabela referente à entidade especializada 'Comentário'
create table comentarios (
    codInteracao varchar(11) not null references interacoes,
    referenciaPub varchar(11) references publicacoes,
    referenciaComentario varchar(11) references comentarios,

    primary key(codInteracao)
);

-- Tabela referente à entidade especializada 'Mensagem'
create table mensagens (
    codInteracao varchar(11) not null references interacoes,
    referenciaLive varchar(11) not null references lives,

    primary key(codInteracao)
);

-- Tabela referente ao relacionamento 'Inscrição'
create table inscritos (
    inscrito varchar(30) not null references contas,
    canal varchar(20) not null references canais,

    primary key (inscrito, canal)
);

-- Tabela referente ao relacionamento 'Membro'
create table membros (
    membro varchar(30) not null references contas,
    canal varchar(20) not null references canais,

    primary key (membro, canal)
);

-- Tabela referente ao relacionamento 'Visualização'
create table visualizacoes (
    conta varchar(30) not null references contas,
    video varchar(11) not null references videos,

    primary key (conta, video)
);

-- Tabela referente ao relacionamento 'Bloqueio'
create table bloqueioAnuncio (
    conta varchar(30) not null references contas,
    anuncio varchar(11) not null references anuncios,

    primary key (conta, anuncio)
);

-- Tabela referente ao relacionamento 'Curtida_a'
create table curtidaAnuncio (
    conta varchar(30) not null references contas,
    anuncio varchar(11) not null references anuncios,

    primary key (conta, anuncio)
);

-- Tabela referente ao relacionamento 'Curtida_pub'
create table curtidaPublicacao (
    conta varchar(30) not null references contas,
    publicacao varchar(11) not null references publicacoes,

    primary key (conta, publicacao)
);

-- Tabela referente ao relacionamento 'Listagem'
create table listagemPlaylist (
    video varchar(11) not null references videos,
    playlist varchar(11) not null references playlists,
    ordem integer not null,

    primary key (video, playlist)
);

-- Tabela referente ao atributo 'tag' da entidade 'Publicação'
create table tags (
    codPub varchar(11) not null references publicacoes,
    tag varchar(20) not null,

    primary key (codPub, tag)
);

-- Tabela referente ao atributo 'legenda' da entidade 'Video'
create table legendas (
    video varchar(11) not null references videos,
    idioma varchar(20) not null,
    caminhoScript varchar(200) not null,

    primary key (video, idioma)
);

-- Tabela referente ao atributo 'imagem' da entidade 'Post de comunidade'
create table imagens (
    codPub varchar(11) not null references postsComunidade,
    caminhoImagem varchar(200) not null,
    surrogateImagem smallint not null,

    primary key (codPub, surrogateImagem)
);
alter table imagens
add constraint limiteImagens check (surrogateImagem in (1, 2, 3, 4, 5));


-- GATILHOS:

-- Premium:
create or replace function premium_valido()
returns trigger as $$
begin
    -- Se a nova instância for pagante,
    if NEW.pagante = true then
        -- verifica se constam as informação sobre cartão e expiração do plano:
        if NEW.numCartao is NULL or NEW.dataExpiracao is NULL then
            raise exception 'Contas pagantes devem vincular informações sobre cartão e data de expiração';
        end if;

        -- anula a informação sobre emailPagante:
        if NEW.emailPagante is not NULL then
            NEW.emailPagante := NULL;
        end if;
    end if;

    -- Se a nova instância for dependente,
    if NEW.pagante = false then
        -- verifica se o plano é familiar:
        if NEW.plano <> 2 then
            raise exception 'Apenas planos familiares (2) podem ter dependentes';
        end if;

        -- verifica se consta referência ao pagante:
        if NEW.emailPagante is NULL then
            raise exception 'Contas dependentes devem referenciar uma conta pagante';
        end if;

        -- verifica se a referência é válida (pagante de um plano familiar):
        if (select pagante from premium where email=NEW.emailPagante) = false or
           (select plano from premium where email=NEW.emailPagante) <> 2 then
            raise exception 'O campo emailPagante deve referenciar uma conta pagante de um plano familiar';
        end if;

        -- verifica se o limite de 3 dependentes por plano familiar é ultrapassado:
        if (select count(*) from premium where emailPagante = NEW.emailPagante) >= 3 then
            raise exception 'O emailPagante % já possui 3 dependentes vinculados', NEW.emailPagante;
        end if;

        -- anula informações sobre cartão e data de expiração:
        if NEW.numCartao is not NULL then
            NEW.numCartao := NULL;
        end if;
        if NEW.dataExpiracao is not NULL then
            NEW.dataExpiracao := NULL;
        end if;
    end if;

    return NEW;
end;
$$ language plpgsql;

create trigger trigger_verificar_premium
before insert or update on premium
for each row execute function premium_valido();

-- Comentários:
create or replace function comentario_valido()
returns trigger as $$
begin
    -- Verifica se o comentario tem uma e apenas uma referência: 
    if (NEW.referenciaComentario is NULL and NEW.referenciaPub is NULL) or
       (NEW.referenciaComentario is not NULL and NEW.referenciaPub is not NULL) then
        raise exception 'Comentários devem possuir uma única referência não nula';
    end if;

    -- Verifica se o comentário referencia a si mesmo:
    if NEW.referenciaComentario = NEW.codInteracao then
        raise exception 'Comentários não podem responder a si mesmos';
    end if;

    return NEW;
end;
$$ language plpgsql;

create trigger trigger_verificar_comentario
before insert or update on comentarios
for each row execute function comentario_valido();

