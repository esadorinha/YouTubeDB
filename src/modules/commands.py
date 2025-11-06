from modules import interface

query = [
    "", # Indexes iniciando em 1
    # 1 Nomes dos usuários que curtiram ao menos 3 publicações sobre minecraft
    "select nomeConta from contas join curtidaPublicacao on (email=conta) join ConteudoMinecraft on (publicacao=codPub) group by nomeConta having count(*) >= 3;",
    # 2 Nomes dos criadores de conteúdo que tem ao menos 3 publicações sobre minecraft
    "select nomeCanal from criadores natural join canais join publicacoes on (idCanal=autoriaPub) natural join ConteudoMinecraft group by nomeCanal having count(*) >= 3;", 
    # 3 Para cada conta que possui pelo menos uma canal, o faturamento total da conta
    """select email, COALESCE(SUM(faturamento), 0::money) AS total_faturamento
    from contas join canais on (email=autoriaCanal) natural join criadores 
    group by email;""", 
    # 4 Canais de criadores de conteúdo que possuem no mínimo 5 vídeos monetizados
    """select nomecanal 
    from canais join publicacoes on (idCanal=autoriaPub) natural join videos
    where monetizado = TRUE
    group by idCanal having count(*)>=5;""", 
    # 5 Playlists que listam apenas vídeos com legenda em inglês (idioma usado aqui como exemplo)
    """select tituloplay
        from playlists P join listagemPlaylist on (codPlay=playlist)
        group by codPlay 
        having count(*) = (select count(*) from listagemPlaylist join legendas using (video)
			where playlist = P.codPlay and idioma = 'inglês');""", 
    # 6 TEMPLATE: O vídeo mais visto do canal {}
    """select codPub from publicacoes p natural join videos join visualizacoes on (codPub=video)
        where autoriaPub = 'canal1'
        group by codPub having count(*) 
					= (select max(visu) from 
                      (select count(*) as visu from publicacoes natural join videos join visualizacoes on (codPub=video) 
                       where autoriaPub=P.autoriaPub group by codPub));""", 
    # 7 Publicações que foram curtidas por todos os inscritos do respectivo canal (autor da publicação)
    """select autoriaPub, codPub from publicacoes p
        where not exists (select inscrito from inscritos where canal=p.autoriaPub
			and inscrito not in (select conta from curtidaPublicacao where publicacao=p.codPub));""", 
    # 8 TEMPLATE: Títulos das lives que arrecadaram mais de {} reais em doações
    """select tituloVideo from videos natural join lives join mensagens on (codPub=referenciaLive) natural join interacoes 
        group by tituloVideo having sum(doacao::numeric) > {};"""
]

def select(table, connection, columns = '*'):
    interface.printTable(connection, f"select {columns} from {table}")
    
def insert(table, connection, values):
    cursor = connection.cursor()
    # Use placeholders (%s) para valores parametrizados
    placeholders = ", ".join(["%s"] * len(values))
    query = f'INSERT INTO "{table}" VALUES ({placeholders})'
    cursor.execute(query, values)  # Passar os valores como segundo argumento
    cursor.close()