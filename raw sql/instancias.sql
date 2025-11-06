
INSERT INTO anuncios (codAnuncio, link, caminhoMidia, nomeEmpresa, paisEmpresa) VALUES
('anuncio0001', 'https://empresa.com/ad1', '/media/ad1.png', 'Empresa A', 'Brasil'),
('anuncio0002', 'https://empresa.com/ad2', '/media/ad2.mp4', 'Empresa B', 'EUA'),
('anuncio0003', 'https://empresa.com/ad3', '/media/ad3.jpg', 'Empresa C', 'Canadá'),
('anuncio0004', 'https://empresa.com/ad4', '/media/ad4.png', 'Empresa D', 'Alemanha'),
('anuncio0005', 'https://empresa.com/ad5', '/media/ad5.gif', 'Empresa E', 'França');

INSERT INTO contas (email, nomeConta, senha, dataNascimento, caminhoAvatar) VALUES
('user1@gmail.com', 'Alice Silva', 'senha1234567890', '1990-05-15', '/avatars/user1.png'),
('user2@gmail.com', 'Bob Oliveira', 'senha456', '1988-12-22', '/avatars/user2.png'),
('user3@gmail.com', 'Carlos Lima', 'senha789', '1995-03-10', NULL),
('user4@gmail.com', 'Daniela Souza', 'senhaabc', '1992-07-19', '/avatars/user4.png'),
('user5@gmail.com', 'Eliana Rocha', 'senhadefxyz', '1985-11-05', NULL),
('user6@gmail.com', 'Fernando Silveira', 'senhaforte', '1997-04-23', '/avatars/user6.png'),
('user7@gmail.com', 'Gabriel Jesus', 'senhaahnes', '2001-12-02', NULL),
('user8@gmail.com', 'Helena Pereira', 'senhadahelena', '2007-07-13', NULL),
('user9@gmail.com', 'Isadora Martins', 'senhakkkkkk', '2003-01-17', '/avatars/user9.png');

INSERT INTO premium (email, pagante, emailPagante, plano, numCartao, dataExpiracao) VALUES
('user1@gmail.com', TRUE, 'user1@gmail.com', 2, 12343456, '2025-06-30'),
('user2@gmail.com', FALSE, 'user1@gmail.com', 2, NULL, NULL),
('user3@gmail.com', TRUE, 'user3@gmail.com', 3, 23423567, '2026-01-31'),
('user4@gmail.com', TRUE, 'user4@gmail.com', 1, 34523678, '2024-12-31'),
('user5@gmail.com', FALSE, 'user1@gmail.com', 2, NULL, NULL),
('user6@gmail.com', FALSE, 'user1@gmail.com', 2, 12343456, '2025-06-30'),           -- O cartão e a data serão tornados nulos;
('user7@gmail.com', TRUE, 'user1@gmail.com', 2, 12343456, '2025-06-30');            -- O emailPagente será tornado nulo;

-- Instâncias falhas (premium):
-- INSERT INTO premium (email, pagante, emailPagante, plano, numCartao, dataExpiracao) VALUES
-- ('user8@gmail.com', FALSE, 'user7@gmail.com', 3, 23423567, '2026-01-31'),           -- Plano errado
-- ('user8@gmail.com', FALSE, NULL, 2, NULL, NULL),                                    -- Falta informar pagante 
-- ('user8@gmail.com', FALSE, 'user4@gmail.com', 2, NULL, NULL),                       -- Referência a um plano errado
-- ('user8@gmail.com', FALSE, 'user1@gmail.com', 2, NULL, NULL),                       -- Excede os 3 dependentes
-- ('user8@gmail.com', TRUE, NULL, 2, NULL, '2025-06-30'),                             -- Falta informar cartão
-- ('user8@gmail.com', TRUE, NULL, 2, 12343456, NULL);                                 -- Falta informar data

INSERT INTO canais (idCanal, nomeCanal, dataCriacao, totalInscritos, totalVisualizacoes, autoriaCanal) VALUES
('canal1', 'Canal de Alice', '2020-01-01', 5000, 200000, 'user1@gmail.com'),
('canal2', 'Bob no Mundo', '2019-06-15', 13000, 1500000, 'user2@gmail.com'),
('canal3', 'Vida de Carlos', '2021-03-10', 2000, 100000, 'user3@gmail.com'),
('canal4', 'Dicas da Daniela', '2018-11-20', 10000, 500000, 'user4@gmail.com'),
('canal5', 'Eliana Explora', '2022-09-05', 800, 40000, 'user5@gmail.com'),
('canal6', 'Tutorial da Alice', '2018-11-20', 1200, 60000, 'user1@gmail.com');

INSERT INTO criadores (idCanal, ranking, faturamento) VALUES
('canal1', 2, 5000.00),
('canal2', 1, 13000.50),
('canal5', 3, 800.25);

INSERT INTO publicacoes (codPub, url, dataPostagem, dataAgendamento, privacidade, alcance, tipoPub, autoriaPub) VALUES
('pub1', 'https://example.com/pub1', '2024-12-01', NULL, 1, 500, 'video', 'canal1'),
('pub2', 'https://example.com/pub2', '2024-12-03', '2024-12-25', 1, 300, 'video', 'canal1'),
('pub3', 'https://example.com/pub3', '2024-12-03', NULL, 1, 1600, 'video', 'canal2'),
('pub4', 'https://example.com/pub4', '2024-12-01', '2024-12-25', 1, 700, 'post', 'canal2'),
('pub5', 'https://example.com/pub5', '2024-12-05', '2024-12-25', 4, 150, 'video', 'canal2'),
('pub6', 'https://example.com/pub6', '2024-12-14', NULL, 3, 500, 'video', 'canal4'),
('pub7', 'https://example.com/pub7', '2024-12-08', '2025-01-05', 1, 300, 'video', 'canal5'),
('pub8', 'https://example.com/pub8', '2024-12-23', '2025-12-25', 4, 45, 'post', 'canal5'),
('pub9', 'https://example.com/pub9', '2024-12-02', NULL, 1, 250, 'video', 'canal6'),
('pub10', 'https://example.com/pub10', '2024-12-03', NULL, 1, 200, 'post', 'canal6'),
('pub11', 'https://example.com/pub11', '2024-10-05', NULL, 1, 1300, 'video', 'canal2'),
('pub12', 'https://example.com/pub12', '2024-10-12', NULL, 1, 1200, 'video', 'canal2'),
('pub13', 'https://example.com/pub13', '2024-10-19', NULL, 1, 900, 'video', 'canal2'),
('pub14', 'https://example.com/pub14', '2024-10-26', NULL, 1, 1500, 'video', 'canal2');

INSERT INTO videos (codPub, tituloVideo, tamanho, duracao, tipoVideo, qualidadeMax, videoCodec, audioCodec, caminhoArquivo, monetizado, comentarios, descricao) VALUES
('pub1', 'MiniVlog de fim de ano', 1024, 300, 1, 5, 'H264', 'AAC', '/videos/vid1.mp4', TRUE, TRUE, NULL), 
('pub2', 'Recap 2024', 512, 60, 2, 5, 'H264', 'AAC', '/videos/vid2.mp4', TRUE, TRUE, NULL), 
('pub3', 'MELHOR FARM DE FERRO DO MINECRAFT???', 2048, 60, 2, 6, 'H265', 'Opus', '/videos/vid3.mkv', TRUE, TRUE, 'Descobrimos a melhor farm de ferro na live do Halloween!'),
('pub5', 'Live especial de Natal', 65536, 6000, 1, 4, 'AV1', 'AAC', '/videos/vid4.mkv', FALSE, TRUE, 'FELIZ NATAL CHAT :-)'),
('pub6', 'Receita de bolo da vovó', 960, 240, 1, 5, 'AV1', 'AAC', '/videos/vid5.mkv', FALSE, FALSE, NULL),
('pub7', 'Explorando a Itália - Passeios, culinária e mais!', 32768, 1200, 1, 6, 'VP9', 'Vorbis', '/videos/vid6.mkv', TRUE, TRUE, 'Se inscreva e ative as notificações para receber mais dicas de viagem <3'),
('pub9', 'Make de natal ao vivo', 31960, 2400, 1, 5, 'H264', 'AAC', '/videos/vid7.mkv', TRUE, TRUE, NULL),
('pub11', 'MOBFARM MAIS ROUBADA DE TODAS!!!', 2048, 60, 2, 6, 'H265', 'Opus', '/videos/vid8.mkv', TRUE, TRUE, NULL),
('pub12', 'VOCÊ NÃO VAI ACREDITAR NO QUE ACONTECEU!!!', 2048, 60, 2, 6, 'H265', 'Opus', '/videos/vid9.mkv', TRUE, TRUE, NULL),
('pub13', 'ENCONTRAMOS UMA CRIATURA ESTRANHA NO BIOMA NOVO!!!', 2048, 60, 2, 6, 'H265', 'Opus', '/videos/vid10.mkv', TRUE, TRUE, NULL),
('pub14', 'O FILME DE MINECRAFT VAI SER BOM???', 2048, 60, 2, 6, 'H265', 'Opus', '/videos/vid11.mkv', TRUE, TRUE, NULL);
    
INSERT INTO lives (codPub, horaInicio, maxEspectadores, chat) VALUES
('pub5', '2024-12-25 18:00:00', 130, TRUE),
('pub9', '2024-12-02 20:30:00', 95, TRUE);

INSERT INTO postsComunidade (codPub, conteudo) VALUES
('pub4', 'Feliz Natal, chat! Muito obrigada por passarem o ano comigo. Nos vemos em 2025 :-)'), 
('pub8', 'Passando para desejar boas festas à todos e agradecer por esse ano. Podem esperar muitas novidades em 2025! Beijos da Eliana e do Gustavo'), 
('pub10', 'Oiii meus seguimores! Vamos ter um vlog especial pros membros no ano novo; vejo vocês lá. Beijinhos de luz S2 S2 S2');

INSERT INTO playlists (codPlay, tituloPlay, privacidade, duracao, autoriaPlay) VALUES
('playlist1', 'Pop music 2024', 2, 13900, 'canal1'), 
('playlist2', 'Zhōngwén shìpín kèchéng', 1, 2394, 'canal2'), 
('playlist3', 'Receitas', 1, 24355, 'canal3'),
('playlist4', 'Musicas pro churrasco', 2, 57293, 'canal4'), 
('playlist5', 'Vlogs na Europa', 1, 14580, 'canal5'), 
('playlist6', 'Tutoriais', 1, 12000, 'canal1'),
('playlist7', 'Tutorial Postgres', 2, 2450, 'canal2'), 
('playlist8', 'Aulas de cálculo', 1, 14580, 'canal3'), 
('playlist9', 'Memes', 1, 344555, 'canal1');

INSERT INTO interacoes (codInteracao, conteudo, horario, tipoInteracao, doacao, autoriaInteracao) VALUES
('inter1', 'Ótima live!', '2024-12-26 18:05:00', 'comentario', NULL, 'user7@gmail.com'),
('inter2', 'Muito obrigada! Feliz Natal!', '2024-12-26 18:10:00', 'comentario', NULL, 'user2@gmail.com'),
('inter3', 'Muito roubado :O', '2024-12-05 16:10:00', 'comentario', NULL, 'user8@gmail.com'),
('inter4', 'Isso mesmo, já estou testando aqui!', '2024-12-14 15:35:00', 'comentario', NULL, 'user3@gmail.com'),
('inter5', 'Que make incrível!', '2024-12-03 13:40:00', 'comentario', NULL, 'user5@gmail.com'),
('inter6', 'Alguém sabe onde consigo ver a live completa?', '2024-12-03 19:00:00', 'comentario', NULL, 'user6@gmail.com'),
('inter7', 'Feliz Natal Bob!', '2024-12-25 17:00:00', 'comentario', 30.00, 'user8@gmail.com'),
('inter8', 'Mensagem privada para a live', '2024-12-25 18:20:00', 'mensagem', 100.00, 'user7@gmail.com'),
('inter9', 'Adorei seu setup', '2024-12-25 18:30:00', 'mensagem', 15.00, 'user3@gmail.com'),
('inter10', 'Qual o nome desse iluminador? Ameiii', '2024-12-02 20:40:00', 'mensagem', 15.00, 'user4@gmail.com'),
('inter11', 'Show de bola essa live de Natal!', '2024-12-25 18:35:00', 'mensagem', 20.00, 'user9@gmail.com');

-- Instâncias falhas (comentarios):
-- INSERT INTO comentarios (codInteracao, referenciaPub, referenciaComentario) VALUES
-- ('inter1', NULL, NULL),
-- ('inter2', 'pub5', 'inter1'),
-- ('inter4', NULL, 'inter4');

-- Instâncias corretas:
INSERT INTO comentarios (codInteracao, referenciaPub, referenciaComentario) VALUES
('inter1', 'pub5', NULL), 
('inter2', NULL, 'inter1'),
('inter3', 'pub3', NULL),
('inter4', NULL, 'inter2'), 
('inter5', 'pub9', NULL), 
('inter6', 'pub3', NULL),
('inter7', 'pub4', NULL);

INSERT INTO mensagens (codInteracao, referenciaLive) VALUES
('inter8', 'pub5'), 
('inter9', 'pub5'), 
('inter10', 'pub9'), 
('inter11', 'pub5'); 

INSERT INTO inscritos (inscrito, canal) VALUES
('user1@gmail.com', 'canal5'), 
('user2@gmail.com', 'canal3'), 
('user2@gmail.com', 'canal5'), 
('user3@gmail.com', 'canal2'), 
('user4@gmail.com', 'canal1'), 
('user4@gmail.com', 'canal6'), 
('user6@gmail.com', 'canal1'), 
('user7@gmail.com', 'canal2'), 
('user9@gmail.com', 'canal2');

INSERT INTO membros (membro, canal) VALUES
('user1@gmail.com', 'canal5'), 
('user3@gmail.com', 'canal2'), 
('user4@gmail.com', 'canal1'), 
('user7@gmail.com', 'canal2'), 
('user9@gmail.com', 'canal2');

INSERT INTO visualizacoes (conta, video) VALUES
('user4@gmail.com', 'pub2'),
('user1@gmail.com', 'pub3'),
('user3@gmail.com', 'pub3'), 
('user6@gmail.com', 'pub3'), 
('user8@gmail.com', 'pub3'), 
('user3@gmail.com', 'pub5'), 
('user7@gmail.com', 'pub5'), 
('user9@gmail.com', 'pub5'), 
('user1@gmail.com', 'pub7'), 
('user3@gmail.com', 'pub7'), 
('user6@gmail.com', 'pub7'), 
('user7@gmail.com', 'pub7'),
('user4@gmail.com', 'pub9'), 
('user5@gmail.com', 'pub9'),
('user3@gmail.com', 'pub11'), 
('user3@gmail.com', 'pub12'), 
('user6@gmail.com', 'pub12'), 
('user3@gmail.com', 'pub13'), 
('user6@gmail.com', 'pub13'), 
('user6@gmail.com', 'pub14');

INSERT INTO bloqueioAnuncio (conta, anuncio) VALUES
('user3@gmail.com', 'anuncio0001'),
('user4@gmail.com', 'anuncio0001'),
('user1@gmail.com', 'anuncio0002'),
('user5@gmail.com', 'anuncio0002'),
('user8@gmail.com', 'anuncio0002'),
('user6@gmail.com', 'anuncio0003'),
('user8@gmail.com', 'anuncio0004'),
('user2@gmail.com', 'anuncio0005');

INSERT INTO curtidaAnuncio (conta, anuncio) VALUES
('user6@gmail.com', 'anuncio0001'),
('user2@gmail.com', 'anuncio0002'),
('user7@gmail.com', 'anuncio0003'),
('user1@gmail.com', 'anuncio0003'),
('user9@gmail.com', 'anuncio0003'),
('user3@gmail.com', 'anuncio0004'),
('user7@gmail.com', 'anuncio0005');

INSERT INTO curtidaPublicacao (conta, publicacao) VALUES
('user3@gmail.com', 'pub3'), 
('user6@gmail.com', 'pub3'), 
('user8@gmail.com', 'pub3'), 
('user3@gmail.com', 'pub4'), 
('user6@gmail.com', 'pub4'), 
('user3@gmail.com', 'pub5'), 
('user9@gmail.com', 'pub5'), 
('user1@gmail.com', 'pub7'),  
('user7@gmail.com', 'pub7'),
('user4@gmail.com', 'pub9'),
('user5@gmail.com', 'pub9'),
('user3@gmail.com', 'pub11'), 
('user3@gmail.com', 'pub12'), 
('user6@gmail.com', 'pub12'), 
('user3@gmail.com', 'pub13'), 
('user6@gmail.com', 'pub13'), 
('user6@gmail.com', 'pub14');

INSERT INTO listagemPlaylist (video, playlist, ordem) VALUES
('pub7', 'playlist2', 7),
('pub3', 'playlist3', 4),
('pub9', 'playlist3', 5);

INSERT INTO tags (codPub, tag) VALUES
('pub2', 'recap'), 
('pub3', 'farm'), 
('pub3', 'ferro'), 
('pub3', 'mine'), 
('pub3', 'minecraft'), 
('pub11', 'minecraft'), 
('pub12', 'minecraft'), 
('pub13', 'minecraft'), 
('pub14', 'minecraft'),  
('pub7', 'italia'), 
('pub7', 'viagem'), 
('pub9', 'make'),
('pub9', 'maquiagem');

INSERT INTO legendas (video, idioma, caminhoScript) VALUES
('pub3', 'português', '/legendas/vid3/pt.srt'), 
('pub3', 'inglês', '/legendas/vid3/en.srt'), 
('pub7', 'português', '/legendas/vid6/pt.srt'),
('pub7', 'inglês', '/legendas/vid6/en.srt'),
('pub7', 'italiano', '/legendas/vid6/it.srt');

INSERT INTO imagens (codPub, caminhoImagem, surrogateImagem) VALUES
('pub4', '/imagens/post4a.png', 1), 
('pub8', '/imagens/foto2.png', 1), 
('pub8', '/imagens/foto6.png', 2),
('pub8', '/imagens/foto13.png', 3),
('pub8', '/imagens/foto39.png', 4),
('pub8', '/imagens/foto71.png', 5);