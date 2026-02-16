% Verifica se o arquivo está carregado corretamente
:- ensure_loaded('Base de Dados/Paises/alemanha.pl').

% Verifica se o predicado museu/6 está definido
:- dynamic(museu/6).

% Verifica se todos os fatos de museu têm 6 argumentos
verificar_fatos_museu :-
    findall(Museu, museu(Museu, _, _, _, _, _), Museus),
    length(Museus, Total),
    write('Total de museus carregados: '), write(Total), nl.

% Verifica se todas as datas são números válidos
verificar_datas_museu :-
    findall(Ano, museu(_, _, _, Ano, _, _), Anos),
    verificar_anos(Anos).

verificar_anos([]).
verificar_anos([Ano|Resto]) :-
    number(Ano),
    verificar_anos(Resto).

% Verifica se todas as cidades são strings válidas
verificar_cidades_museu :-
    findall(Cidade, museu(_, Cidade, _, _, _, _), Cidades),
    verificar_cidades(Cidades).

verificar_cidades([]).
verificar_cidades([Cidade|Resto]) :-
    string(Cidade),
    verificar_cidades(Resto).

% Executa todas as verificações
verificar_base_dados :-
    write('Verificando base de dados de museus...'), nl,
    verificar_fatos_museu,
    verificar_datas_museu,
    verificar_cidades_museu,
    write('Verificação concluída.'), nl.


%museu(Nome, Cidade, Tipo de Museu, AnoFundacao, Descricao, facto curioso).

% Museus de Berlim

% 1. Pergamonmuseum
museu('Pergamonmuseum', 'Berlim', 'Arte e Arqueologia', 1930, 'Um dos mais importantes museus de arte antiga do mundo, parte da Ilha dos Museus.', 'Abriga o Altar de Pérgamo, reconstruído dentro do museu.').

% 2. Neues Museum
museu('Neues Museum', 'Berlim', 'Arqueologia', 1855, 'Apresenta coleções do Egito Antigo e pré-história, famoso pelo busto de Nefertiti.', 'Foi gravemente danificado na WWII e reconstruído em 2009.').

% 3. Alte Nationalgalerie
museu('Alte Nationalgalerie', 'Berlim', 'Arte', 1876, 'Apresenta obras do neoclassicismo, romantismo, impressionismo e início do modernismo.', 'O edifício tem a forma de um templo antigo sobre um alto pedestal.').

% 4. Bode-Museum
museu('Bode-Museum', 'Berlim', 'Arte e Escultura', 1904, 'Conhecido por sua coleção de esculturas, arte bizantina e moedas.', 'Localizado na ponta norte da Ilha dos Museus, com arquitetura impressionante.').

% 5. Gemäldegalerie
museu('Gemäldegalerie', 'Berlim', 'Pintura', 1830, 'Abriga uma das mais importantes coleções de pinturas europeias do século XIII ao XVIII.', 'Possui obras de mestres como Rembrandt, Rubens e Dürer.').

% 6. Hamburger Bahnhof
museu('Hamburger Bahnhof', 'Berlim', 'Arte Contemporânea', 1996, 'Antiga estação ferroviária transformada em museu de arte contemporânea.', 'Um dos poucos edifícios de estação sobreviventes do século XIX em Berlim.').

% 7. Kupferstichkabinett
museu('Kupferstichkabinett', 'Berlim', 'Arte em Papel', 1831, 'Museu de desenhos e gravuras, uma das maiores coleções gráficas do mundo.', 'Possui mais de 500.000 obras em papel.').

% 8. Kunstgewerbemuseum
museu('Kunstgewerbemuseum', 'Berlim', 'Artes Decorativas', 1867, 'Museu de artes aplicadas com objetos do medieval ao contemporâneo.', 'Possui uma famosa coleção de porcelanas e móveis históricos.').

% 9. Deutsches Historisches Museum
museu('Deutsches Historisches Museum', 'Berlim', 'História', 1987, 'Apresenta a história da Alemanha desde a Idade Média até o presente.', 'Localizado no Zeughaus, o edifício mais antigo da avenida Unter den Linden.').

% 10. Jüdisches Museum Berlin
museu('Jüdisches Museum Berlin', 'Berlim', 'História Judaica', 2001, 'Documenta dois milênios de história judaico-alemã.', 'O edifício em forma de raio é uma obra arquitetônica famosa de Daniel Libeskind.').

% 11. DDR Museum
museu('DDR Museum', 'Berlim', 'História Social', 2006, 'Museu interativo sobre a vida na Alemanha Oriental.', 'Permite que visitantes abram gavetas e explorem recriações de ambientes da RDA.').

% 12. Museum für Naturkunde
museu('Museum für Naturkunde', 'Berlim', 'História Natural', 1810, 'Um dos maiores museus de história natural da Alemanha, famoso por seu dinossauro.', 'Abriga o maior esqueleto montado de dinossauro do mundo.').

% 13. Topographie des Terrors
museu('Topographie des Terrors', 'Berlim', 'História', 1987, 'Documenta a história das instituições de terror nazistas.', 'Localizado no antigo quartel-general da Gestapo e SS.').

% 14. AlliiertenMuseum
museu('AlliiertenMuseum', 'Berlim', 'História', 1998, 'Conta a história das potências ocidentais na Berlim do pós-guerra.', 'Possui um avião usado durante a Ponte Aérea de Berlim.').

% 15. Museum Blindenwerkstatt Otto Weidt
museu('Museum Blindenwerkstatt Otto Weidt', 'Berlim', 'História', 2005, 'Documenta a história de Otto Weidt que protegeu judeus durante o Holocausto.', 'Localizado na antiga oficina de escovas de Weidt.').

% 16. KW Institute for Contemporary Art
museu('KW Institute for Contemporary Art', 'Berlim', 'Arte Contemporânea', 1991, 'Espaço de exposições e eventos de arte contemporânea.', 'Organiza a Berlin Biennale de arte contemporânea.').

% 17. Berlinische Galerie
museu('Berlinische Galerie', 'Berlim', 'Arte Moderna', 1975, 'Museu de arte moderna, fotografia e arquitetura de Berlim.', 'Focado em artistas com conexões a Berlim.').

% 18. Sammlung Boros
museu('Sammlung Boros', 'Berlim', 'Arte Contemporânea', 2008, 'Coleção privada de arte contemporânea em um bunker da WWII.', 'O edifício foi usado como bunker e depois como clube noturno.').

% 19. Haus am Waldsee
museu('Haus am Waldsee', 'Berlim', 'Arte', 1946, 'Museu de arte moderna e contemporânea em uma villa histórica.', 'Primeiro museu de arte moderna no setor soviético após a WWII.').

% 20. C/O Berlin
museu('C/O Berlin', 'Berlim', 'Fotografia', 2000, 'Espaço de exposições de fotografia contemporânea.', 'Localizado na antiga Königliche Postfuhramt.').

% 21. Computerspielemuseum
museu('Computerspielemuseum', 'Berlim', 'Tecnologia', 1997, 'Museu dedicado à história dos videogames.', 'Possui mais de 300 jogos jogáveis.').

% 22. Museum der Dinge
museu('Museum der Dinge', 'Berlim', 'Design', 1973, 'Museu de cultura material do século XX.', 'Exibe mais de 40.000 objetos do cotidiano.').

% 23. Schwules Museum
museu('Schwules Museum', 'Berlim', 'História LGBTQ+', 1985, 'Documenta a história e cultura da comunidade LGBTQ+.', 'Um dos primeiros museus do gênero no mundo.').

% 24. Museum für Kommunikation
museu('Museum für Kommunikation', 'Berlim', 'Comunicação', 1872, 'Museu da história das comunicações e tecnologia postal.', 'Possui uma coleção de selos raros e históricos.').

% 25. Deutsches Technikmuseum
museu('Deutsches Technikmuseum', 'Berlim', 'Tecnologia', 1982, 'Grande museu de tecnologia com trens, aviões e navios.', 'Tem um avião C-47 usado na Ponte Aérea de Berlim.').

% 26. Bröhan-Museum
museu('Bröhan-Museum', 'Berlim', 'Arte Decorativa', 1973, 'Especializado em Art Nouveau, Art Deco e Funcionalismo.', 'Baseado na coleção particular de Karl H. Bröhan.').

% 27. Museum Europäischer Kulturen
museu('Museum Europäischer Kulturen', 'Berlim', 'Etnologia', 1999, 'Documenta culturas e modos de vida europeus.', 'Possui mais de 280.000 objetos culturais.').

% 28. Museum für Fotografie
museu('Museum für Fotografie', 'Berlim', 'Fotografia', 2004, 'Dedicado à fotografia histórica e contemporânea.', 'Abriga o espólio fotográfico de Helmut Newton.').

% 29. Märkisches Museum
museu('Märkisches Museum', 'Berlim', 'História Local', 1874, 'Museu da história e cultura da região de Brandemburgo.', 'Localizado em um edifício que imita vários estilos arquitetônicos.').

% 30. Museum Berggruen
museu('Museum Berggruen', 'Berlim', 'Arte Moderna', 1996, 'Abriga a coleção de Heinz Berggruen de arte moderna.', 'Focado em Picasso, Klee, Matisse e Giacometti.').

% 31. Georg Kolbe Museum
museu('Georg Kolbe Museum', 'Berlim', 'Escultura', 1950, 'Dedicado ao escultor Georg Kolbe e à escultura moderna.', 'Localizado na antiga casa e estúdio do artista.').

% 32. Kunsthaus Dahlem
museu('Kunsthaus Dahlem', 'Berlim', 'Arte', 2015, 'Centro de arte moderna do pós-guerra e arte contemporânea.', 'Localizado no antigo estúdio do escultor Arno Breker.').

% 33. Museum für Asiatische Kunst
museu('Museum für Asiatische Kunst', 'Berlim', 'Arte Asiática', 1906, 'Abriga uma das mais importantes coleções de arte asiática na Europa.', 'Possui artefatos de 9.000 anos de história.').

% 34. Museum für Islamische Kunst
museu('Museum für Islamische Kunst', 'Berlim', 'Arte Islâmica', 1904, 'Apresenta arte e cultura do mundo islâmico do século VIII ao XIX.', 'Abriga a fachada de Mshatta, um presente do sultão otomano.').

% 35. Museum für Vor- und Frühgeschichte
museu('Museum für Vor- und Frühgeschichte', 'Berlim', 'Arqueologia', 1829, 'Apresenta a pré-história e proto-história da Europa e Oriente Próximo.', 'Possui o famoso "Tesouro de Príamo" encontrado por Schliemann.').

% 36. Gedenkstätte Berliner Mauer
museu('Gedenkstätte Berliner Mauer', 'Berlim', 'Memorial', 1998, 'Memorial da divisão alemã e vítimas do Muro de Berlim.', 'Inclui o último pedaço do Muro com a "faixa da morte" intacta.').

% 37. Gedenkstätte Deutscher Widerstand
museu('Gedenkstätte Deutscher Widerstand', 'Berlim', 'Memorial', 1980, 'Memorial da resistência alemã ao nazismo.', 'Localizado no Bendlerblock, local da tentativa de golpe de 1944.').

% 38. Anne Frank Zentrum
museu('Anne Frank Zentrum', 'Berlim', 'Memorial', 1998, 'Afiliado à Casa de Anne Frank em Amsterdã, sobre sua vida e legado.', 'Apresenta a única exposição permanente sobre Anne Frank na Alemanha.').

% 39. Museum Karlshorst
museu('Museum Karlshorst', 'Berlim', 'História Militar', 1967, 'Documenta a história da guerra germano-soviética e rendição alemã em 1945.', 'Localizado no edifício onde foi assinada a rendição alemã em 1945.').

% 40. Museum Nikolaikirche
museu('Museum Nikolaikirche', 'Berlim', 'História e Arte Religiosa', 1987, 'Museu da história de Berlim na igreja mais antiga da cidade.', 'A igreja remonta ao século XIII.').

% 41. Altes Museum
museu('Altes Museum', 'Berlim', 'Arte Antiga', 1830, 'Abriga a coleção de antiguidades da Antiguidade Clássica.', 'Um dos mais importantes exemplos da arquitetura neoclássica.').

% 42. Neue Nationalgalerie
museu('Neue Nationalgalerie', 'Berlim', 'Arte Moderna', 1968, 'Projetado por Mies van der Rohe, abriga arte do século XX.', 'O edifício é considerado um ícone da arquitetura moderna.').

% 43. Futurium
museu('Futurium', 'Berlim', 'Ciência e Tecnologia', 2019, 'Explora possíveis futuros da humanidade em tecnologia, natureza e sociedade.', 'Possui um laboratório onde visitantes podem experimentar tecnologias futuras.').

% 44. Museum für Film und Fernsehen
museu('Museum für Film und Fernsehen', 'Berlim', 'Cinema', 2000, 'Documenta a história do cinema e televisão alemães.', 'Possui itens como o vestido de Marlene Dietrich e modelos de Metropolis.').

% 45. Bauhaus-Archiv
museu('Bauhaus-Archiv', 'Berlim', 'Design e Arquitetura', 1979, 'Dedicado à história e influência da escola Bauhaus.', 'O edifício foi projetado por Walter Gropius, fundador da Bauhaus.').

% 46. Käthe-Kollwitz-Museum
museu('Käthe-Kollwitz-Museum', 'Berlim', 'Arte', 1986, 'Dedicado à vida e obra da artista expressionista Käthe Kollwitz.', 'Possui a maior coleção de obras de Kollwitz no mundo.').

% 47. Buchstabenmuseum
museu('Buchstabenmuseum', 'Berlim', 'Tipografia', 2008, 'Museu dedicado à preservação de letras e sinais tipográficos.', 'Salva letras de neon e placas ameaçadas de demolição.').

% 48. Ramones Museum
museu('Ramones Museum', 'Berlim', 'Música', 2005, 'Dedicado à banda de punk rock The Ramones.', 'Possui mais de 1.000 itens memorabilia dos Ramones.').

% 49. Stasimuseum
museu('Stasimuseum', 'Berlim', 'História', 1990, 'Localizado na antiga sede da Stasi, mostra métodos de espionagem da RDA.', 'Inclui o escritório original de Erich Mielke, chefe da Stasi.').

% 50. SchwuZ Museum
museu('SchwuZ Museum', 'Berlim', 'História LGBTQ+', 2017, 'Documenta a história do clube SchwuZ e da cena queer de Berlim.', 'Parte do famoso clube noturno LGBTQ+ de Berlim.').


% Museus de Munique (Munique)

museu('Alte Pinakothek', 'Munique', 'Arte', 1836, 'Um dos mais antigos museus do mundo, abriga uma coleção de mestres europeus dos séculos XIV ao XVIII.', 'O edifício foi gravemente danificado na Segunda Guerra Mundial mas as obras foram evacuadas a tempo.').

museu('Neue Pinakothek', 'Munique', 'Arte', 1853, 'Apresenta arte europeia do final do século XVIII até o início do século XX.', 'Foi o primeiro museu do mundo dedicado à arte contemporânea quando foi fundado.').

museu('Pinakothek der Moderne', 'Munique', 'Arte Moderna', 2002, 'Um dos maiores museus do mundo para arte moderna e contemporânea, design e arquitetura.', 'O edifício tem uma impressionante escadaria em espiral que é uma atração por si só.').

museu('Museum Brandhorst', 'Munique', 'Arte Contemporânea', 2009, 'Apresenta obras de arte contemporânea, com foco em artistas como Cy Twombly e Andy Warhol.', 'A fachada colorida do museu é composta por 36.000 barras de cerâmica esmaltada.').

museu('Deutsches Museum', 'Munique', 'Ciência e Tecnologia', 1903, 'Um dos maiores museus de ciência e tecnologia do mundo, com mais de 28.000 objetos expostos.', 'Tem uma réplica em tamanho real de uma mina de carvão no subsolo.').

museu('Bayerisches Nationalmuseum', 'Munique', 'Arte e Cultura', 1855, 'Apresenta arte e cultura da Baviera desde a Idade Média até o século XIX.', 'Possui uma das maiores coleções de presépios do mundo.').

museu('Städtische Galerie im Lenbachhaus', 'Munique', 'Arte', 1929, 'Conhecido por sua coleção do movimento expressionista Der Blaue Reiter (O Cavaleiro Azul).', 'O museu está localizado na antiga vila do pintor Franz von Lenbach.').

museu('Museum Fünf Kontinente', 'Munique', 'Etnologia', 1868, 'Um dos primeiros museus etnológicos da Europa, com artefatos de culturas não europeias.', 'Originalmente chamado de "Museu Estadual de Etnologia".').

museu('Staatliche Antikensammlungen', 'Munique', 'Arqueologia', 1848, 'Dedicado a antiguidades gregas, romanas e etruscas.', 'A coleção inclui o famoso "Jovem de Magdalensberg".').

museu('Villa Stuck', 'Munique', 'Arte', 1968, 'Antiga residência e estúdio do artista Franz von Stuck, agora museu de arte.', 'O edifício é um exemplo impressionante do estilo Jugendstil.').

museu('NS-Dokumentationszentrum', 'Munique', 'História', 2015, 'Documenta a história do Nacional Socialismo em Munique.', 'Localizado no local da antiga sede do Partido Nazista.').

museu('Münchner Stadtmuseum', 'Munique', 'História da Cidade', 1888, 'Apresenta a história e cultura de Munique desde a Idade Média até os dias atuais.', 'Possui a maior coleção mundial de presépios.').

museu('Jüdisches Museum München', 'Munique', 'História Judaica', 2007, 'Documenta a história e cultura judaica em Munique.', 'O edifício foi projetado para lembrar a palavra "Zachor" (lembre-se).').

museu('Kunstbau', 'Munique', 'Arte Contemporânea', 1994, 'Espaço de exposições localizado acima da estação de metrô Königsplatz.', 'Foi construído em um espaço originalmente destinado a ventilação do metrô.').

museu('Paläontologisches Museum', 'Munique', 'Paleontologia', 1946, 'Exibe fósseis e esqueletos de dinossauros e outros animais pré-históricos.', 'Abriga o esqueleto de um Archaeopteryx, o "elo perdido" entre dinossauros e aves.').

museu('Museum Mensch und Natur', 'Munique', 'História Natural', 1990, 'Museu interativo sobre a natureza e a evolução humana.', 'Possui um modelo em tamanho real de um cérebro humano que os visitantes podem "caminhar".').

museu('BMW Museum', 'Munique', 'Automotivo', 1973, 'Mostra a história da BMW e seus veículos icônicos.', 'O edifício tem a forma de uma tigela, simbolizando a "tigela de idéias" da BMW.').

museu('Valentin-Karlstadt-Musäum', 'Munique', 'Cultura Popular', 1959, 'Dedicado ao humorista Karl Valentin e sua parceira Liesl Karlstadt.', 'O nome "Musäum" é uma brincadeira com a palavra "Museu".').

museu('Staatliches Museum Ägyptischer Kunst', 'Munique', 'Arte Egípcia', 2013, 'Apresenta arte e artefatos do antigo Egito.', 'O edifício subterrâneo foi projetado para evocar uma tumba egípcia.').

museu('Sammlung Schack', 'Munique', 'Arte', 1909, 'Apresenta pinturas alemãs do século XIX da coleção do Conde Adolf Friedrich von Schack.', 'O museu mantém a disposição original das obras como desejado pelo Conde Schack.').

museu('Museum Reich der Kristalle', 'Munique', 'Mineralogia', 1858, 'Exibe uma impressionante coleção de minerais e pedras preciosas.', 'Possui um meteorito que caiu na Baviera em 1492.').

museu('Museum für Abgüsse Klassischer Bildwerke', 'Munique', 'Arte Clássica', 1869, 'Contém moldes de gesso de esculturas clássicas gregas e romanas.', 'Muitos dos moldes são de obras destruídas ou danificadas desde então.').

museu('Archäologische Staatssammlung', 'Munique', 'Arqueologia', 1885, 'Apresenta achados arqueológicos da Baviera desde a Idade da Pedra até a Idade Média.', 'Possui o maior tesouro de moedas romanas encontrado na Alemanha.').

museu('Bayerisches Staatsarchiv', 'Munique', 'Arquivo', 1946, 'O arquivo estadual da Baviera, com documentos históricos importantes.', 'Guarda documentos com mais de 1000 anos de idade.').

museu('Kunsthalle München', 'Munique', 'Arte', 2014, 'Espaço para exposições temporárias de arte contemporânea.', 'Localizado no antigo edifício do museu de arte da cidade.').

museu('Jewish Echo Museum', 'Munique', 'História Judaica', 2007, 'Documenta a história da comunidade judaica na Baviera.', 'Foi fundado pelo jornal judaico "Jewish Echo".').

museu('Literaturhaus München', 'Munique', 'Literatura', 1997, 'Centro cultural dedicado à literatura e eventos literários.', 'Está localizado em uma vila histórica do século XIX.').

museu('Spielzeugmuseum', 'Munique', 'Brinquedos', 1983, 'Exibe uma coleção de brinquedos históricos, especialmente bonecas e casas de boneca.', 'Possui uma casa de bonecas que pertenceu à rainha Elizabeth II quando criança.').

museu('Münchner Künstlerhaus', 'Munique', 'Arte', 1900, 'Casa dos artistas de Munique, com exposições e eventos culturais.', 'O edifício foi parcialmente destruído na Segunda Guerra e reconstruído.').

museu('Museum of Urban and Contemporary Art', 'Munique', 'Arte Urbana', 2016, 'Dedicado à arte urbana e contemporânea, com foco em street art.', 'Foi fundado pelo colecionador Christian Utz.').

% Museus de Hamburgo

% 1. Hamburger Kunsthalle
museu('Hamburger Kunsthalle', 'Hamburgo', 'Arte', 1850, 
      'Um dos maiores museus de arte da Alemanha, com coleções que vão da Idade Média até a arte contemporânea.',
      'Possui a maior coleção de obras de Philipp Otto Runge, importante pintor romântico alemão.').

% 2. Museum für Kunst und Gewerbe Hamburg
museu('Museum für Kunst und Gewerbe Hamburg', 'Hamburgo', 'Arte e Design', 1874,
      'Museu dedicado a artes aplicadas, design e cultura material desde a Antiguidade até o presente.',
      'Abriga uma das mais importantes coleções de instrumentos musicais históricos da Europa.').

% 3. Internationales Maritimes Museum Hamburg
museu('Internationales Maritimes Museum Hamburg', 'Hamburgo', 'Marítimo', 2008,
      'Localizado num antigo armazém portuário, apresenta 3000 anos de história marítima humana.',
      'Possui mais de 40.000 miniaturas de navios e 5.000 obras de arte marítima.').

% 4. Miniatur Wunderland
museu('Miniatur Wunderland', 'Hamburgo', 'Modelos em miniatura', 2000,
      'A maior maquete ferroviária do mundo, com paisagens impressionantemente detalhadas.',
      'Tem mais de 15 km de trilhos em escala HO (1:87) e um aeroporto com aviões que realmente decolam.').

% 5. Deichtorhallen
museu('Deichtorhallen', 'Hamburgo', 'Arte Contemporânea', 1989,
      'Um dos maiores centros de arte contemporânea da Europa, em dois edifícios históricos.',
      'Os edifícios são exemplos impressionantes da arquitetura de halls de mercado do início do século XX.').

% 6. Bucerius Kunst Forum
museu('Bucerius Kunst Forum', 'Hamburgo', 'Arte', 2002,
      'Espaço de exposições temporárias com foco em arte de alta qualidade de diferentes épocas.',
      'Realiza apenas quatro exposições por ano, cada uma com curadoria excepcional.').

% 7. Hamburg Museum
museu('Hamburg Museum', 'Hamburgo', 'História', 1908,
      'Museu histórico que conta a história da cidade desde seus primórdios até os dias atuais.',
      'Possui uma reconstrução em escala real de uma rua de Hamburgo no século XVII.').

% 8. Kunstverein Hamburg
museu('Kunstverein Hamburg', 'Hamburgo', 'Arte Contemporânea', 1817,
      'Uma das associações de arte mais antigas da Alemanha, focada em arte contemporânea.',
      'Foi fundado por um grupo de cidadãos que incluía o famoso pintor Philipp Otto Runge.').

% 9. Speicherstadtmuseum
museu('Speicherstadtmuseum', 'Hamburgo', 'História', 1995,
      'Dedicado à história do distrito de armazéns Speicherstadt, Patrimônio Mundial da UNESCO.',
      'Mostra como eram armazenadas mercadorias como café, chá e especiarias nos séculos XIX e XX.').

% 10. Chocoversum
museu('Chocoversum', 'Hamburgo', 'Chocolate', 2008,
      'Museu interativo onde os visitantes podem acompanhar a jornada do cacau até se tornar chocolate.',
      'Os visitantes podem criar sua própria barra de chocolate personalizada.').

% 11. Spicy's Gewürzmuseum
museu('Spicy\'s Gewürzmuseum', 'Hamburgo', 'Especiarias', 1991,
      'Único museu da Europa dedicado exclusivamente a especiarias, localizado no Speicherstadt.',
      'Permite cheirar e provar mais de 50 especiarias diferentes.').

% 12. Museum der Arbeit
museu('Museum der Arbeit', 'Hamburgo', 'História Social', 1997,
      'Mostra a transformação do trabalho desde a industrialização até os dias atuais.',
      'Ocupa o local de uma antiga fábrica de borracha.').

% 13. Altonaer Museum
museu('Altonaer Museum', 'Hamburgo', 'Cultura Regional', 1863,
      'Focado na história cultural e arte da região do norte da Alemanha.',
      'Possui uma coleção impressionante de modelos de navios e arte popular regional.').

% 14. Jenisch Haus
museu('Jenisch Haus', 'Hamburgo', 'Arte e História', 1834,
      'Villa neoclássica que abriga coleções de arte e mobiliário dos séculos XVIII e XIX.',
      'Foi construída para o comerciante e senador Martin Johann Jenisch.').

% 15. BallinStadt Auswanderermuseum
museu('BallinStadt Auswanderermuseum', 'Hamburgo', 'Emigração', 2007,
      'Museu que conta a história dos milhões de europeus que emigraram para a América através de Hamburgo.',
      'Possui um banco de dados com nomes de mais de 5 milhões de emigrantes.').

% 16. Hafenmuseum Hamburg
museu('Hafenmuseum Hamburg', 'Hamburgo', 'Portuário', 2008,
      'Mostra a história do porto de Hamburgo com equipamentos originais e navios históricos.',
      'Os visitantes podem operar uma grua portuária real dos anos 1920.').

% 17. Medizinhistorisches Museum
museu('Medizinhistorisches Museum', 'Hamburgo', 'Medicina', 1921,
      'Apresenta a história da medicina com instrumentos médicos históricos e patológicos.',
      'Possui uma coleção única de preparações anatômicas do século XIX.').

% 18. Zoologisches Museum
museu('Zoologisches Museum', 'Hamburgo', 'Zoologia', 1843,
      'Museu de história natural com coleções zoológicas impressionantes.',
      'Abriga o esqueleto de uma baleia que encalhou no Elba em 1723.').

% 19. Erotic Art Museum
museu('Erotic Art Museum', 'Hamburgo', 'Arte Erótica', 1992,
      'Exibe arte erótica através dos tempos, desde antiguidades até obras contemporâneas.',
      'Foi fundado pelo editor de revistas eróticas Beate Uhse.').

% 20. Dialog im Dunkeln
museu('Dialog im Dunkeln', 'Hamburgo', 'Experiência Sensorial', 1989,
      'Exposição onde os visitantes exploram ambientes na completa escuridão, guiados por deficientes visuais.',
      'Foi criado pelo filósofo Andreas Heinecke e já foi replicado em mais de 30 países.').


% Museus de Colônia (Köln)

% 1. Museum Ludwig
museu('Museum Ludwig', 'Köln', 'Arte Moderna', 1976, 
    'Abriga uma das maiores coleções de arte moderna na Europa, com ênfase em Pop Art, Expressionismo e surrealismo.',
    'Possui a terceira maior coleção de obras de Picasso do mundo.').

% 2. Wallraf-Richartz-Museum
museu('Wallraf-Richartz-Museum', 'Köln', 'Arte', 1824,
    'Um dos três principais museus de arte da Alemanha, com obras desde a Idade Média até o início do século XX.',
    'Abriga a pintura "Madonna no Arvoredo de Rosas" de Stefan Lochner, um tesouro da arte medieval.').

% 3. Römisch-Germanisches Museum
museu('Römisch-Germanisches Museum', 'Köln', 'Arqueologia', 1946,
    'Dedicado à herança romana e germânica de Colônia, exibindo achados arqueológicos da região.',
    'Construído em torno do famoso mosaico de Dionísio descoberto em 1941.').

% 4. Schokoladenmuseum
museu('Schokoladenmuseum', 'Köln', 'Temático/Comida', 1993,
    'Museu interativo que conta a história do chocolate desde as civilizações astecas até a produção moderna.',
    'Possui uma fonte de chocolate de 3 metros de altura onde os visitantes podem mergulhar waffles.').

% 5. Museum Schnütgen
museu('Museum Schnütgen', 'Köln', 'Arte Sacra Medieval', 1906,
    'Especializado em arte religiosa medieval, com esculturas, manuscritos e objetos litúrgicos.',
    'Localizado na igreja românica de St. Cecilia, um monumento histórico por si só.').

% 6. Kolumba
museu('Kolumba', 'Köln', 'Arte Contemporânea e Sacra', 2007,
    'Museu da arquidiocese de Colônia que combina arte antiga e contemporânea em um edifício projetado por Peter Zumthor.',
    'Construído sobre as ruínas da igreja gótica de St. Kolumba, destruída na Segunda Guerra.').

% 7. NS-Dokumentationszentrum
museu('NS-Dokumentationszentrum', 'Köln', 'Histórico', 1988,
    'Memorial e centro de documentação sobre o período nazista em Colônia.',
    'Localizado no antigo quartel-general da Gestapo em Colônia, com celas preservadas com inscrições de prisioneiros.').

% 8. Museum für Angewandte Kunst
museu('Museum für Angewandte Kunst', 'Köln', 'Arte Aplicada', 1888,
    'Apresenta design e artes aplicadas desde a Idade Média até o presente, incluindo móveis, joias e têxteis.',
    'O edifício pós-moderno foi projetado pelo arquiteto italiano Aldo Rossi.').

% 9. Duftmuseum im Farina-Haus
museu('Duftmuseum im Farina-Haus', 'Köln', 'Temático/Perfume', 1709,
    'Museu dedicado à história da água de colônia e da perfumaria, na casa onde Johann Maria Farina criou a Eau de Cologne.',
    'Farina nomeou sua fragrância em homenagem à sua nova cidade natal, Colônia.').

% 10. Käthe-Kollwitz-Museum Köln
museu('Käthe-Kollwitz-Museum Köln', 'Köln', 'Arte/Biográfico', 1985,
    'O primeiro museu do mundo dedicado exclusivamente à obra da artista expressionista Käthe Kollwitz.',
    'Abriu no centenário do nascimento da artista, que é conhecida por suas poderosas representações da condição humana.').

% 11. Museum für Ostasiatische Kunst
museu('Museum für Ostasiatische Kunst', 'Köln', 'Arte Asiática', 1913,
    'Apresenta arte da China, Coreia e Japão, com coleções de cerâmica, pintura e escultura.',
    'Seu jardim japonês é considerado um dos mais autênticos da Europa.').

% 12. EL-DE-Haus
museu('EL-DE-Haus', 'Köln', 'Histórico', 1988,
    'Antiga sede da Gestapo em Colônia, agora um memorial com exposições sobre o terror nazista.',
    'O nome vem das iniciais do proprietário original, Leopold Dahmen (L.D.).').

% 13. Karnevalsmuseum
museu('Karnevalsmuseum', 'Köln', 'Cultural', 2005,
    'Documenta a história e tradições do famoso carnaval de Colônia.',
    'O carnaval de Colônia é um dos maiores festivais de rua da Europa, atraindo milhões de visitantes.').

% 14. Sport & Olympia Museum
museu('Sport & Olympia Museum', 'Köln', 'Esportes', 1999,
    'Mostra a história do esporte desde os tempos antigos até os Jogos Olímpicos modernos.',
    'Localizado em um antigo armazém portuário às margens do Reno.').

% 15. Skulpturenpark Köln
museu('Skulpturenpark Köln', 'Köln', 'Arte ao Ar Livre', 1997,
    'Parque de esculturas contemporâneas que muda a cada dois anos com novas instalações.',
    'Um dos poucos parques de escultura na Europa que apresenta exclusivamente arte contemporânea.').

% 16. Agfa Foto-Historama
museu('Agfa Foto-Historama', 'Köln', 'Fotografia', 2005,
    'Apresenta a história da fotografia através de câmeras, equipamentos e imagens históricas.',
    'Parte do Museu Ludwig, mostra uma das maiores coleções de equipamentos fotográficos históricos.').

% 17. Kölner Karnevalsmuseum
museu('Kölner Karnevalsmuseum', 'Köln', 'Cultural', 2005,
    'Dedicado à tradição única do carnaval de Colônia, com trajes, documentos e objetos históricos.',
    'Apresenta os famosos "Bützchen" (beijinhos carnavalescos) e a tradição das "Dreigestirn".').

% 18. Schatzkammer St. Ursula
museu('Schatzkammer St. Ursula', 'Köln', 'Religioso', 1920,
    'Tesouro da Basílica de St. Ursula contendo relíquias e arte sacra.',
    'Diz a lenda que St. Ursula foi martirizada com 11.000 virgens - o museu exibe ossos que supostamente pertencem a elas.').

% 19. Museum für Geologie und Paläontologie
museu('Museum für Geologie und Paläontologie', 'Köln', 'Ciências Naturais', 1988,
    'Mostra fósseis e formações geológicas da região da Renânia.',
    'Possui um esqueleto completo de um dinossauro Plateosaurus.').

% 20. Kölnisches Stadtmuseum
museu('Kölnisches Stadtmuseum', 'Köln', 'História da Cidade', 1888,
    'Apresenta a história de Colônia desde a Idade Média até os tempos modernos.',
    'Inclui a famosa maquete da cidade medieval de Colônia antes de sua destruição em 1888.').


% Museus de Frankfurt  

% 1. Städel Museum  
museu('Städel Museum', 'Frankfurt', 'Arte', 1815,  
    'Um dos museus de arte mais importantes da Alemanha, com obras desde o século XIV até ao contemporâneo.',  
    'Possui uma coleção de mais de 3.000 pinturas, incluindo obras de Rembrandt, Monet e Picasso.').  

% 2. Liebieghaus  
museu('Liebieghaus', 'Frankfurt', 'Escultura', 1909,  
    'Museu de esculturas com peças desde a Antiguidade até ao século XIX.',  
    'O edifício é uma villa neoclássica que pertenceu ao Barão von Liebieg.').  

% 3. Museum für Moderne Kunst (MMK)  
museu('Museum für Moderne Kunst', 'Frankfurt', 'Arte Contemporânea', 1991,  
    'Dedicado à arte contemporânea, com obras dos anos 1960 até hoje.',  
    'O edifício tem um formato triangular, sendo conhecido como "Torta de Arte".').  

% 4. Senckenberg Naturmuseum  
museu('Senckenberg Naturmuseum', 'Frankfurt', 'História Natural', 1907,  
    'Um dos maiores museus de história natural da Europa, com fósseis e esqueletos de dinossauros.',  
    'Tem uma das maiores coleções de dinossauros do mundo, incluindo um Tiranossauro Rex.').  

% 5. Historisches Museum Frankfurt  
museu('Historisches Museum Frankfurt', 'Frankfurt', 'História', 1878,  
    'Apresenta a história da cidade desde a Idade Média até aos dias atuais.',  
    'Possui uma maquete detalhada de Frankfurt no século XVII.').  

% 6. Jüdisches Museum Frankfurt  
museu('Jüdisches Museum Frankfurt', 'Frankfurt', 'História Judaica', 1988,  
    'Dedicado à história e cultura judaica em Frankfurt.',  
    'O museu está localizado no antigo palácio da família Rothschild.').  

% 7. Museum Angewandte Kunst (MAK)  
museu('Museum Angewandte Kunst', 'Frankfurt', 'Arte Aplicada', 1985,  
    'Focado em design, moda e artes decorativas.',  
    'O edifício moderno foi projetado pelo arquiteto Richard Meier.').  

% 8. Archäologisches Museum Frankfurt  
museu('Archäologisches Museum Frankfurt', 'Frankfurt', 'Arqueologia', 1937,  
    'Exibe achados arqueológicos desde a Pré-História até à Idade Média.',  
    'Tem uma coleção notável de artefatos romanos encontrados na região.').  

% 9. Deutsches Filmmuseum  
museu('Deutsches Filmmuseum', 'Frankfurt', 'Cinema', 1984,  
    'Museu dedicado à história do cinema e da produção cinematográfica.',  
    'Possui equipamentos históricos de filmagem, incluindo câmeras antigas.').  

% 10. Museum für Kommunikation  
museu('Museum für Kommunikation', 'Frankfurt', 'Comunicação', 1958,  
    'Explora a evolução da comunicação, desde o correio até à era digital.',  
    'Tem uma coleção de selos raros, incluindo o "Blue Mauritius".').  

% 11. Weltkulturen Museum  
museu('Weltkulturen Museum', 'Frankfurt', 'Etnografia', 1904,  
    'Dedicado a culturas não-europeias, com artefatos de África, Ásia e América.',  
    'Possui mais de 65.000 objetos de diferentes culturas.').  

% 12. Portikus  
museu('Portikus', 'Frankfurt', 'Arte Contemporânea', 1987,  
    'Espaço de exposições para arte experimental e contemporânea.',  
    'Localiza-se numa pequena ilha no rio Meno.').  

% 13. Caricatura Museum  
museu('Caricatura Museum', 'Frankfurt', 'Humor e Caricatura', 2008,  
    'Museu dedicado à arte satírica e ao humor gráfico.',  
    'Possui obras dos famosos cartunistas da revista "Titanic".').  

% 14. Dialogmuseum  
museu('Dialogmuseum', 'Frankfurt', 'Experiência Sensorial', 2005,  
    'Oferece exposições no escuro, onde os visitantes exploram o mundo sem visão.',  
    'Os guias são pessoas com deficiência visual.').  

% 15. Geldmuseum der Deutschen Bundesbank  
museu('Geldmuseum der Deutschen Bundesbank', 'Frankfurt', 'Economia e Dinheiro', 1999,  
    'Exibe a história do dinheiro, bancos e políticas monetárias.',  
    'Tem um verdadeiro lingote de ouro que os visitantes podem tocar.').  

% 16. Frankfurter Goethe-Haus  
museu('Frankfurter Goethe-Haus', 'Frankfurt', 'Literatura', 1863,  
    'Casa onde nasceu Johann Wolfgang von Goethe, agora um museu sobre sua vida e obra.',  
    'Contém manuscritos originais de Goethe, incluindo "Fausto".').  

% 17. Museum für Post und Kommunikation  
museu('Museum für Post und Kommunikation', 'Frankfurt', 'História Postal', 1958,  
    'Mostra a evolução dos serviços postais e de telecomunicações.',  
    'Expõe um dos primeiros telefones de Alexander Graham Bell.').  

% 18. Bibelhaus Erlebnis Museum  
museu('Bibelhaus Erlebnis Museum', 'Frankfurt', 'Religião', 2003,  
    'Museu interativo sobre a Bíblia e sua influência cultural.',  
    'Possui uma réplica de um barco da época de Jesus.').  

% 19. EXPERIMINTA ScienceCenter  
museu('EXPERIMINTA ScienceCenter', 'Frankfurt', 'Ciência Interativa', 2011,  
    'Museu hands-on com experimentos científicos para todas as idades.',  
    'Os visitantes podem gerar eletricidade pedalando uma bicicleta.').  

% 20. Struwwelpeter-Museum  
museu('Struwwelpeter-Museum', 'Frankfurt', 'Literatura Infantil', 1977,  
    'Dedicado ao personagem "Struwwelpeter" e ao seu autor, Heinrich Hoffmann.',  
    'O livro "Struwwelpeter" foi um dos primeiros best-sellers infantis.').  


% Dresden Museums
museu('Gemäldegalerie Alte Meister', 'Dresden', 'Arte', 1560, 'Uma das mais importantes coleções de pinturas dos mestres antigos na Europa.', 'Contém a famosa "Madonna Sistina" de Rafael.').
museu('Grünes Gewölbe', 'Dresden', 'Tesouro/História', 1723, 'O museu do tesouro histórico que abriga a maior coleção de tesouros na Europa.', 'Possui a escultura "O Cortejo dos Mouros" feita de marfim, com mais de 600 peças.').
museu('Mathematisch-Physikalischer Salon', 'Dresden', 'Ciência/História', 1728, 'Museu dedicado a instrumentos matemáticos e físicos históricos.', 'Abriga o globo celeste mais antigo da Alemanha, datado de 1530.').
museu('Albertinum', 'Dresden', 'Arte', 1889, 'Museu de arte moderna e escultura, parte das Coleções de Arte Estatais de Dresden.', 'Foi completamente renovado após as inundações de 2002.').
museu('Residenzschloss Dresden', 'Dresden', 'História/Arte', 1485, 'Antigo palácio real dos reis da Saxônia, agora um complexo de museus.', 'Possui a maior coleção de armas e armaduras históricas da Alemanha.').
museu('Verkehrsmuseum Dresden', 'Dresden', 'Transporte', 1956, 'Museu dedicado à história dos transportes na Alemanha.', 'Abriu no local do antigo estábulo real do Palácio de Dresden.').
museu('Militärhistorisches Museum', 'Dresden', 'Militar', 1914, 'Museu da história militar alemã, projetado por Daniel Libeskind.', 'O edifício foi atingido por uma bomba durante a Segunda Guerra Mundial.').
museu('Deutsches Hygiene-Museum', 'Dresden', 'Ciência/Medicina', 1912, 'Museu dedicado ao corpo humano e à ciência médica.', 'Abriga o famoso "Homem de Vidro", um modelo transparente do corpo humano.').
museu('Stadtmuseum Dresden', 'Dresden', 'História', 1891, 'Museu da história da cidade de Dresden.', 'Possui uma maquete de Dresden antes da destruição na Segunda Guerra.').
museu('Kunsthalle im Lipsius-Bau', 'Dresden', 'Arte', 1894, 'Galeria de arte contemporânea e exposições temporárias.', 'O edifício foi reconstruído após a reunificação alemã.').
museu('Panometer Dresden', 'Dresden', 'Arte/História', 2006, 'Museu que apresenta panoramas de 360 graus do artista Yadegar Asisi.', 'O panorama atual mostra Dresden em 1945 após os bombardeios.').
museu('Japanisches Palais', 'Dresden', 'Cultura/História', 1715, 'Antigo palácio que agora abriga coleções etnográficas e de história natural.', 'Foi construído para abrigar a coleção de porcelanas de Augusto, o Forte.').
museu('Museum für Völkerkunde', 'Dresden', 'Etnografia', 1875, 'Museu de etnografia com coleções de culturas não europeias.', 'Possui mais de 90.000 objetos de todos os continentes.').
museu('Festung Dresden', 'Dresden', 'História/Militar', 1545, 'Museu na fortaleza histórica de Dresden.', 'Parte dos túneis subterrâneos ainda pode ser visitada.').
museu('Erich Kästner Museum', 'Dresden', 'Literatura', 1999, 'Museu dedicado ao famoso escritor alemão Erich Kästner.', 'O museu fica na antiga casa da família Kästner.').
museu('Puppentheatersammlung', 'Dresden', 'Teatro/Marionetes', 1952, 'Museu dedicado ao teatro de marionetes e bonecos.', 'Possui mais de 50.000 bonecos de todo o mundo.').
museu('Carl-Maria-von-Weber Museum', 'Dresden', 'Música', 1948, 'Museu dedicado ao compositor romântico Carl Maria von Weber.', 'Está localizado na casa onde Weber viveu seus últimos anos.').
museu('Leonhardi-Museum', 'Dresden', 'Arte', 1884, 'Museu de arte com foco em artistas regionais.', 'Foi fundado pelo pintor Eduard Leonhardi.').
museu('Kraszewski-Museum', 'Dresden', 'Literatura', 1960, 'Museu dedicado ao escritor polonês Józef Ignacy Kraszewski.', 'Kraszewski viveu no exílio nesta casa por 20 anos.').
museu('Schillerhäuschen', 'Dresden', 'Literatura/História', 1785, 'Pequena casa onde Friedrich Schiller escreveu parte de "Ode à Alegria".', 'A letra da ode foi mais tarde usada no hino da UE.').

% Leipzig Museums
museu('Museum der Bildenden Künste', 'Leipzig', 'Arte', 1848, 'Museu de belas artes com obras desde a Idade Média até o presente.', 'O edifício atual é um cubo de vidro inaugurado em 2004.').
museu('GRASSI Museum für Angewandte Kunst', 'Leipzig', 'Arte Aplicada', 1874, 'Um dos mais importantes museus de artes aplicadas na Alemanha.', 'Possui coleções de art nouveau e art déco notáveis.').
museu('Zeitgeschichtliches Forum Leipzig', 'Leipzig', 'História', 1999, 'Museu dedicado à história contemporânea alemã, especialmente o período da RDA.', 'Tem foco especial na Revolução Pacífica de 1989.').
museu('Bach-Museum', 'Leipzig', 'Música', 1985, 'Museu dedicado ao compositor Johann Sebastian Bach.', 'Localizado perto da igreja onde Bach trabalhou como cantor.').
museu('Naturkundemuseum Leipzig', 'Leipzig', 'História Natural', 1906, 'Museu de história natural com foco na região da Saxônia.', 'Possui um esqueleto completo de um elefante africano.').
museu('Museum für Druckkunst', 'Leipzig', 'Técnica/Arte', 1994, 'Museu da arte da impressão e técnicas relacionadas.', 'Ainda opera oficinas com máquinas históricas funcionando.').
museu('Ägyptisches Museum', 'Leipzig', 'Arqueologia', 1842, 'Museu com coleção de antiguidades egípcias.', 'Possui uma das coleções mais antigas de egiptologia na Europa.').
museu('Schillerhaus Leipzig', 'Leipzig', 'Literatura/História', 1841, 'Casa onde Friedrich Schiller escreveu "Ode à Alegria".', 'É a mais antiga casa de poeta preservada na Alemanha.').
museu('Mendelssohn-Haus', 'Leipzig', 'Música', 1997, 'Museu na última residência do compositor Felix Mendelssohn.', 'Contém o único estúdio de composição preservado de Mendelssohn.').
museu('Museum für Stadtgeschichte', 'Leipzig', 'História', 1909, 'Museu da história da cidade de Leipzig.', 'Localizado no antigo prefeitura da cidade, um edifício renascentista.').
museu('Sportmuseum Leipzig', 'Leipzig', 'Esporte', 1977, 'Museu dedicado à história do esporte na Alemanha.', 'Mostra a história dos Jogos Olímpicos desde 1896.').
museu('Museum für Musikinstrumente', 'Leipzig', 'Música', 1929, 'Museu com uma das maiores coleções de instrumentos musicais na Europa.', 'Possui mais de 5.000 instrumentos de várias épocas.').
museu('Forum of Contemporary History', 'Leipzig', 'História', 2001, 'Museu sobre a história alemã após 1945.', 'Tem foco especial na vida cotidiana na RDA.').
museu('Galerie für Zeitgenössische Kunst', 'Leipzig', 'Arte Contemporânea', 1990, 'Galeria de arte contemporânea com exposições temporárias.', 'Um dos primeiros museus de arte contemporânea na Alemanha Oriental.').
museu('Völkerschlachtdenkmal Museum', 'Leipzig', 'História/Monumento', 1913, 'Museu no monumento da Batalha das Nações de 1813.', 'O monumento é um dos maiores da Europa, com 91 metros de altura.').

% Stuttgart
museu('Staatsgalerie Stuttgart', 'Stuttgart', 'Arte', 1843, 'Um dos mais importantes museus de arte na Alemanha, com obras desde o século XIV até o presente.', 'Possui uma das maiores coleções de obras de Picasso na Alemanha.').
museu('Mercedes-Benz Museum', 'Stuttgart', 'Automotivo', 2006, 'Apresenta a história do automóvel e da marca Mercedes-Benz desde seus primórdios.', 'O edifício foi inspirado no design de um motor de carro.').
museu('Porsche Museum', 'Stuttgart', 'Automotivo', 2009, 'Mostra a história da Porsche e seus carros esportivos icônicos.', 'Abriga o primeiro Porsche 911 já construído.').
museu('Kunstmuseum Stuttgart', 'Stuttgart', 'Arte Contemporânea', 2005, 'Focado em arte moderna e contemporânea, especialmente artistas da região.', 'O edifício é um cubo de vidro que brilha à noite.').
museu('Linden-Museum', 'Stuttgart', 'Etnográfico', 1911, 'Um dos principais museus etnográficos da Europa, com artefatos de culturas não europeias.', 'Possui uma coleção de máscaras africanas raras.').
museu('Haus der Geschichte Baden-Württemberg', 'Stuttgart', 'Histórico', 1992, 'Apresenta a história da região de Baden-Württemberg.', 'Tem um vestido usado pela rainha Elizabeth II em exposição.').
museu('Württembergisches Landesmuseum', 'Stuttgart', 'Histórico/Cultural', 1862, 'Mostra a história cultural e artística da região da Suábia.', 'Abriga os tesouros da família real de Württemberg.').
museu('StadtPalais – Museum für Stuttgart', 'Stuttgart', 'História Urbana', 2018, 'Dedicado à história e desenvolvimento da cidade de Stuttgart.', 'Possui um modelo em escala da cidade antes da Segunda Guerra.').
museu('Museum am Löwentor', 'Stuttgart', 'História Natural', 1985, 'Focado em paleontologia e geologia da região.', 'Tem o maior fóssil de dinossauro já encontrado na Alemanha.').
museu('Weissenhofmuseum', 'Stuttgart', 'Arquitetura', 2006, 'Mostra a história do assentamento Weissenhof, um marco da arquitetura moderna.', 'Projetado por Le Corbusier, é Patrimônio Mundial da UNESCO.').
museu('Hegel-Haus', 'Stuttgart', 'Biográfico', 1991, 'Casa natal do filósofo Georg Wilhelm Friedrich Hegel, agora museu.', 'Ainda mantém a escrivaninha original de Hegel.').
museu('Lapidarium', 'Stuttgart', 'Arqueológico', 1989, 'Exibe esculturas e artefatos de pedra da região.', 'Possui um altar romano completo do século 2.').
museu('Spielzeugmuseum Stuttgart', 'Stuttgart', 'Brinquedos', 1989, 'Mostra a história dos brinquedos, especialmente produção local.', 'Tem uma coleção rara de brinquedos da era comunista.').
museu('Museum für Konkrete Kunst', 'Stuttgart', 'Arte Concreta', 1987, 'Dedicado à arte concreta e construtivista.', 'Um dos poucos museus no mundo focados neste movimento.').
museu('Feuerwehrmuseum', 'Stuttgart', 'Bombeiros', 1989, 'Apresenta a história dos equipamentos e veículos de bombeiros.', 'Inclui uma bomba manual do século 18 ainda funcional.').

% Nuremberg
museu('Germanisches Nationalmuseum', 'Nuremberg', 'Cultural', 1852, 'O maior museu de cultura germânica no mundo.', 'Possui o globo terrestre mais antigo que mostra a América.').
museu('Albrecht-Dürer-Haus', 'Nuremberg', 'Biográfico', 1871, 'Casa do famoso artista renascentista Albrecht Dürer.', 'Ainda tem a prensa de impressão original do século 16.').
museu('Dokumentationszentrum Reichsparteitagsgelände', 'Nuremberg', 'Histórico', 2001, 'Documenta a história dos comícios nazistas e da Segunda Guerra.', 'Localizado no incompleto Congress Hall nazista.').
museu('Spielzeugmuseum Nürnberg', 'Nuremberg', 'Brinquedos', 1971, 'Celebra a tradição de Nuremberg como capital dos brinquedos.', 'Tem uma casa de bonecas do século 17 com 5 andares.').
museu('DB Museum', 'Nuremberg', 'Transportes', 1899, 'O museu oficial da Deutsche Bahn, mostrando a história ferroviária.', 'Possui a réplica do primeiro trem da Alemanha.').
museu('Neues Museum Nürnberg', 'Nuremberg', 'Arte Contemporânea', 2000, 'Dedicado a arte e design contemporâneos.', 'O edifício é um exemplo de arquitetura modernista.').
museu('Mittelalterliche Lochgefängnisse', 'Nuremberg', 'Histórico', 1973, 'Prisões medievais sob a prefeitura da cidade.', 'As celas ainda têm grafites originais dos prisioneiros.').
museu('Stadtmuseum Fembohaus', 'Nuremberg', 'História Urbana', 1953, 'Museu da cidade localizado em uma casa mercantil do século 16.', 'Possui um modelo da cidade em 1630.').
museu('Museum Industriekultur', 'Nuremberg', 'Industrial', 1988, 'Mostra o desenvolvimento industrial da região.', 'Inclui uma linha de produção de motores original.').
museu('Kunsthalle Nürnberg', 'Nuremberg', 'Arte', 1967, 'Espaço para exposições temporárias de arte moderna.', 'Foi um dos primeiros museus a exibir arte contemporânea na Alemanha.').
museu('Naturhistorisches Museum', 'Nuremberg', 'História Natural', 1801, 'Focado em zoologia, geologia e paleontologia.', 'Tem um esqueleto completo de um dinossauro Allosaurus.').
museu('Museum Tucherschloss', 'Nuremberg', 'Histórico', 1999, 'Mostra a vida da família Tucher, uma importante dinastia local.', 'Possui a única sala de banquetes renascentista intacta.').
museu('Verkehrsmuseum Nürnberg', 'Nuremberg', 'Transportes', 1986, 'Dedicado à história dos transportes urbanos.', 'Tem bondes históricos ainda funcionais.').
museu('Memorium Nürnberger Prozesse', 'Nuremberg', 'Histórico', 2010, 'Documenta os julgamentos de Nuremberg após a Segunda Guerra.', 'Localizado na sala do tribunal original.').
museu('Museum für Kommunikation', 'Nuremberg', 'Tecnologia', 1902, 'Mostra a história das telecomunicações na Alemanha.', 'Possui uma coleção única de telefones antigos.').

% Bonn
museu('Haus der Geschichte', 'Bonn', 'Histórico', 1994, 'Apresenta a história da Alemanha após 1945.', 'Tem um pedaço original do Muro de Berlim.').
museu('Kunstmuseum Bonn', 'Bonn', 'Arte', 1947, 'Focado em arte alemã do pós-guerra, especialmente expressionismo renano.', 'Possui a maior coleção de obras de August Macke.').
museu('Deutsches Museum Bonn', 'Bonn', 'Ciência/Tecnologia', 1995, 'Ramificação do famoso museu de Munique, focada em pesquisa alemã.', 'Exibe o primeiro laboratório de pesquisa nuclear da Alemanha.').
museu('Beethoven-Haus', 'Bonn', 'Biográfico', 1893, 'Casa natal de Ludwig van Beethoven, agora museu.', 'Guarda o último piano de Beethoven.').
museu('Museum Koenig', 'Bonn', 'História Natural', 1934, 'Um dos principais museus de zoologia do país.', 'Foi aqui que foi declarada a República Federal da Alemanha em 1948.').
museu('Ägyptisches Museum', 'Bonn', 'Arqueológico', 2001, 'Mostra artefatos do antigo Egito.', 'Possui uma múmia com seu sarcófago original.').
museu('Frauenmuseum', 'Bonn', 'Arte/História', 1981, 'Dedicado à história e conquistas das mulheres.', 'Primeiro museu do gênero no mundo.').
museu('Arithmeum', 'Bonn', 'Matemática', 1999, 'Mostra a história das máquinas de calcular.', 'Tem uma coleção única de ábacos antigos.').
museu('Rheinisches Landesmuseum', 'Bonn', 'Arqueológico', 1820, 'Documenta a história da região renana desde a pré-história.', 'Abriga o esqueleto do homem de Neandertal mais antigo encontrado.').
museu('Akademisches Kunstmuseum', 'Bonn', 'Arte Clássica', 1818, 'Museu de antiguidades da universidade, com esculturas clássicas.', 'Possui cópias romanas de esculturas gregas perdidas.').


% Bremen
museu('Universum Science Center', 'Bremen', 'Ciência interativa', 2000, 'Museu interativo de ciências com exposições práticas sobre tecnologia, humanos e natureza', 'O edifício tem formato de uma concha ou baleia').
museu('Focke-Museum', 'Bremen', 'História de Bremen', 1922, 'Museu estadual que apresenta a história e cultura de Bremen desde a pré-história até o presente', 'Possui um moinho de vento histórico em seu terreno').
museu('Kunsthalle Bremen', 'Bremen', 'Arte clássica e moderna', 1823, 'Importante museu de arte com obras desde a Idade Média até arte contemporânea', 'Foi um dos primeiros museus na Alemanha a adquirir obras de impressionistas franceses').
museu('Übersee-Museum', 'Bremen', 'Etnografia e história natural', 1896, 'Museu que combina exposições sobre culturas mundiais e história natural', 'Possui um enorme elefante empalhado como peça central').
museu('Weserburg Museum für moderne Kunst', 'Bremen', 'Arte contemporânea', 1991, 'Maior museu de arte contemporânea no noroeste da Alemanha, localizado em uma ilha no rio Weser', 'Foi instalado em um antigo armazém portuário').
museu('Gerhard Marcks Haus', 'Bremen', 'Esculturas', 1969, 'Museu dedicado à escultura moderna, especialmente obras de Gerhard Marcks', 'Abriga cerca de 400 esculturas e 12.000 desenhos').
museu('Hafenmuseum Speicher XI', 'Bremen', 'História portuária', 1998, 'Museu que documenta a história do porto e navegação de Bremen', 'Localizado em um armazém histórico de algodão').
museu('Bremer Geschichtenhaus', 'Bremen', 'História encenada', 2007, 'Museu vivo onde atores representam cenas da história de Bremen', 'Visitantes podem interagir com os personagens históricos').
museu('Schiffahrtsmuseum', 'Bremen', 'Marítimo', 1975, 'Museu dedicado à história marítima e navegação de Bremen', 'Inclui um navio-museu ancorado no rio Weser').
museu('Lichtkunstmuseum', 'Bremen', 'Arte com luz', 2018, 'Primeiro museu do mundo dedicado exclusivamente à arte com luz', 'As obras mudam completamente quando vistas em diferentes horários do dia').

% Hanôver
museu('Sprengel Museum', 'Hanôver', 'Arte moderna', 1979, 'Um dos mais importantes museus de arte moderna na Alemanha', 'Possui a maior coleção de obras de Kurt Schwitters').
museu('August Kestner Museum', 'Hanôver', 'Arte e cultura antiga', 1889, 'Apresenta arte e artefatos do Egito antigo, Grécia, Roma e outras civilizações', 'É o museu mais antigo de Hanôver').
museu('Landesmuseum Hannover', 'Hanôver', 'História natural e arte', 1856, 'Museu estadual com coleções de história natural, etnologia e arte', 'Possui um impressionante esqueleto de baleia em exposição').
museu('Museum Augusteum', 'Hanôver', 'Arte do século XIX', 2000, 'Abriga a coleção de arte dos séculos 11 ao 19 dos antigos duques de Hanôver', 'O edifício foi reconstruído após a Segunda Guerra Mundial').
museu('Historisches Museum Hannover', 'Hanôver', 'História', 1903, 'Documenta a história da cidade desde a Idade Média até o presente', 'Possui uma maquete detalhada de Hanôver antes da destruição na guerra').
museu('Busch Museum', 'Hanôver', 'Humor gráfico', 1937, 'Dedicado ao famoso cartunista Wilhelm Busch e seu trabalho', 'Inclui os desenhos originais de "Max und Moritz"').
museu('Blindenmuseum', 'Hanôver', 'Cultura tátil', 1989, 'Museu único que permite experiências sensoriais para compreender a vida dos cegos', 'Visitantes podem explorar todo o museu de olhos vendados').
museu('Museum für Energiegeschichte', 'Hanôver', 'História da energia', 1995, 'Mostra a evolução da tecnologia de energia desde o século 19', 'Possui uma impressionante coleção de antigos aparelhos elétricos').
museu('Fürstenhaus Herrenhausen', 'Hanôver', 'Arte barroca', 2013, 'Apresenta arte e história da dinastia Hanôver no palácio Herrenhausen', 'O espelho de banho da princesa é uma das peças mais curiosas').
museu('TUI Musäum', 'Hanôver', 'História do turismo', 2004, 'Museu corporativo que mostra a evolução da indústria do turismo', 'Possui cartazes de viagens históricos raros').

% Düsseldorf
museu('Kunstsammlung NRW', 'Düsseldorf', 'Arte moderna', 1961, 'Uma das mais importantes coleções de arte moderna na Europa', 'O edifício K20 tem uma impressionante fachada de granito negro').
museu('Museum Kunstpalast', 'Düsseldorf', 'Arte clássica a contemporânea', 1913, 'Museu de arte com obras desde o século 3 a.C. até arte contemporânea', 'Possui uma das melhores coleções de vidro artístico do mundo').
museu('NRW-Forum', 'Düsseldorf', 'Fotografia e mídia', 1978, 'Centro de exposições para fotografia, design e cultura pop', 'Já apresentou exposições de ícones como Andy Warhol e David Bowie').
museu('Hetjens-Museum', 'Düsseldorf', 'Cerâmica histórica', 1909, 'Museu especializado em cerâmica e porcelana de todo o mundo', 'Possui peças que datam de 6.000 a.C.').
museu('Filmmuseum Düsseldorf', 'Düsseldorf', 'Cinema', 1993, 'Documenta a história do cinema com ênfase no cinema alemão', 'Possui uma coleção de câmeras históricas raras').
museu('Goethe-Museum', 'Düsseldorf', 'Literatura', 1987, 'Dedicado à vida e obra do famoso escritor Johann Wolfgang von Goethe', 'Abriga a maior coleção de edições originais fora de Weimar').
museu('Schifffahrtmuseum', 'Düsseldorf', 'Navios históricos', 1984, 'Museu marítimo localizado em um navio histórico ancorado no Reno', 'O navio-museu já transportou carvão no século passado').
museu('Mahn- und Gedenkstätte', 'Düsseldorf', 'Memorial Holocausto', 1987, 'Memorial às vítimas do nazismo da região', 'Localizado no local de um antigo escritório da Gestapo').
museu('KIT - Kunst im Tunnel', 'Düsseldorf', 'Arte experimental', 2007, 'Espaço de arte contemporânea localizado em um túnel sob o Reno', 'A temperatura constante do túnel é ideal para preservar obras de arte').
museu('Stadtmuseum Düsseldorf', 'Düsseldorf', 'História da cidade', 1984, 'Documenta a história de Düsseldorf desde suas origens', 'Possui uma coleção única de pinturas do Carnaval de Düsseldorf').

% Weimar
museu('Bauhaus-Museum', 'Weimar', 'Design e arquitetura', 1995, 'Apresenta a história da famosa escola de design Bauhaus', 'Weimar foi onde a Bauhaus foi fundada em 1919').
museu('Goethe-Nationalmuseum', 'Weimar', 'Literatura', 1885, 'Dedicado à vida e obra de Johann Wolfgang von Goethe', 'Inclui a casa onde Goethe viveu e trabalhou por 50 anos').
museu('Schiller-Museum', 'Weimar', 'Literatura', 1847, 'Museu sobre Friedrich Schiller localizado em sua última residência', 'Schiller escreveu 'Guilherme Tell' nesta casa').
museu('Liszt-Haus', 'Weimar', 'Música', 1887, 'Museu dedicado ao compositor Franz Liszt em sua antiga residência', 'Liszt deu aulas de piano neste local para alunos de toda a Europa').
museu('Neues Museum Weimar', 'Weimar', 'Arte contemporânea', 1999, 'Museu de arte contemporânea com foco em arte após 1945', 'O edifício é um exemplo notável de arquitetura moderna em Weimar').
museu('Museum für Ur- und Frühgeschichte', 'Weimar', 'Arqueologia', 1952, 'Apresenta achados arqueológicos da Turíngia desde a Idade da Pedra', 'Possui um impressionante tesouro de moedas da Idade Média').
museu('Gedenkstätte Buchenwald', 'Weimar', 'Memorial', 1958, 'Memorial no local do antigo campo de concentração nazista', 'O memorial foi criado por sobreviventes do campo').
museu('Kunsthalle Harry Graf Kessler', 'Weimar', 'Arte', 1999, 'Galeria de arte nomeada em homenagem ao influente crítico de arte', 'Kessler foi um importante patrono da arte moderna no início do século 20').
museu('Waffenmuseum', 'Weimar', 'Armas históricas', 1923, 'Exibe armas e armaduras desde a Idade Média até o século 19', 'Possui uma coleção de armas de caça que pertenceram a Goethe').
museu('Pumpenmuseum', 'Weimar', 'Tecnologia industrial', 1996, 'Museu dedicado à história das bombas e tecnologia de bombeamento', 'Inclui uma bomba de incêndio manual do século 18').

% Potsdam
museu('Museum Barberini', 'Potsdam', 'Arte impressionista', 2017, 'Museu de arte com foco em impressionismo e arte moderna', 'O edifício é uma reconstrução fiel do palácio Barberini original').
museu('Filmmuseum Potsdam', 'Potsdam', 'Cinema', 1981, 'Museu do cinema localizado no antigo estábulo real', 'Potsdam foi o centro da indústria cinematográfica alemã antes da guerra').
museu('Haus der Brandenburgisch-Preußischen Geschichte', 'Potsdam', 'História regional', 2003, 'Apresenta a história de Brandemburgo e Prússia', 'Localizado em um antigo estábulo real transformado').
museu('Naturkundemuseum Potsdam', 'Potsdam', 'História natural', 1770, 'Museu de ciências naturais com foco na fauna regional', 'Possui um aquário com peixes nativos dos rios da região').
museu('Jan Bouman Haus', 'Potsdam', 'Arquitetura holandesa', 1993, 'Museu que documenta a influência holandesa na arquitetura de Potsdam', 'A casa é um exemplo típico de construção holandesa do século 18').
museu('Militärhistorisches Museum', 'Potsdam', 'História militar', 2011, 'Ramo do Museu Histórico Militar alemão', 'Localizado em um antigo arsenal militar').
museu('Kutschstall Museum', 'Potsdam', 'História regional', 1981, 'Museu sobre a história cultural de Brandemburgo', 'O edifício era originalmente um estábulo para carruagens reais').
museu('Einsteinhaus', 'Potsdam', 'Biográfico', 2005, 'Cabaña onde Albert Einstein passou verões trabalhando', 'Einstein velejava no lago próximo durante pausas em seu trabalho').
museu('Dampfmaschinenhaus', 'Potsdam', 'Engenharia histórica', 1985, 'Antiga casa de máquinas a vapor transformada em museu', 'A máquina a vapor original ainda está em condições de funcionamento').
museu('Museum FLUXUS+', 'Potsdam', 'Arte experimental', 2008, 'Dedicado ao movimento Fluxus e arte contemporânea', 'Wolf Vostell, um dos fundadores do Fluxus, tem obras destacadas aqui').

% Heidelberg
museu('Kurpfälzisches Museum', 'Heidelberg', 'Arte e história', 1879, 'Museu que apresenta a história e arte da região do Palatinado', 'Possui uma coleção de pinturas do período renascentista alemão').
museu('Deutsches Apotheken-Museum', 'Heidelberg', 'Farmácia histórica', 1937, 'Museu dedicado à história da farmácia na Alemanha', 'Localizado no castelo de Heidelberg, possui reconstruções de farmácias antigas').
museu('Carl Bosch Museum', 'Heidelberg', 'Prêmio Nobel', 1998, 'Museu dedicado à vida e trabalho do químico Carl Bosch', 'Bosch foi premiado com o Nobel de Química em 1931').
museu('Völkerkundemuseum', 'Heidelberg', 'Etnografia', 1921, 'Museu de etnografia com coleções de culturas não-europeias', 'Possui artefatos da África, Ásia e Oceania').
museu('Heidelberger Kunstverein', 'Heidelberg', 'Arte contemporânea', 1869, 'Associação de arte que promove artistas contemporâneos', 'Uma das mais antigas associações de arte na Alemanha').
museu('Museum Haus Cajeth', 'Heidelberg', 'Arte bruta', 2005, 'Museu dedicado à arte bruta e outsider', 'Nomeado em homenagem ao colecionador Gustav Cajeth').
museu('Sammlung Prinzhorn', 'Heidelberg', 'Arte psiquiátrica', 2001, 'Coleção de obras de arte criadas por pacientes psiquiátricos', 'Baseada na coleção original de Hans Prinzhorn dos anos 1920').
museu('Heidelberg Forum for Art', 'Heidelberg', 'Arte contemporânea', 1986, 'Espaço para exposições de arte contemporânea internacional', 'Localizado em uma antiga fábrica de tabaco').
museu('Bonsai-Museum', 'Heidelberg', 'Arte botânica', 2000, 'Museu dedicado à arte do bonsai', 'Possui exemplares com mais de 100 anos de idade').
museu('Zoo Museum', 'Heidelberg', 'História zoológica', 1973, 'Museu sobre a história da zoologia e animais extintos', 'Parte do jardim zoológico de Heidelberg').

% Rostock
museu('Kunsthalle Rostock', 'Rostock', 'Arte moderna', 1969, 'Maior museu de arte no estado de Mecklemburgo-Pomerânia Ocidental', 'Construído como presente para o 20º aniversário da RDA').
museu('Schifffahrtsmuseum', 'Rostock', 'Navios históricos', 1968, 'Museu marítimo localizado em um navio histórico', 'O navio-museu "Traditionsschiff" foi construído em 1952').
museu('Kulturhistorisches Museum', 'Rostock', 'História cultural', 1859, 'Museu da história cultural da região', 'Possui uma coleção de arte sacra medieval').
museu('Museum im Kloster zum Heiligen Kreuz', 'Rostock', 'História religiosa', 1977, 'Museu localizado em um antigo mosteiro cisterciense', 'O mosteiro foi fundado em 1270').
museu('Heimatmuseum Warnemünde', 'Rostock', 'História local', 1930, 'Museu sobre a história do distrito costeiro de Warnemünde', 'Mostra a vida dos pescadores tradicionais').
museu('DKB-KUBUS', 'Rostock', 'Arte contemporânea', 2004, 'Espaço de exposições para arte contemporânea', 'Localizado em um cubo de vidro arquitetônico').
museu('Bernsteinmuseum', 'Rostock', 'Âmbar', 2000, 'Museu dedicado ao âmbar do Báltico', 'Possui inclusões de insetos fossilizados no âmbar').
museu('Museum für Alltagsgeschichte', 'Rostock', 'História cotidiana', 1990, 'Museu sobre a vida cotidiana na RDA', 'Mostra objetos do dia-a-dia na Alemanha Oriental').
museu('Rostocker Münzkabinett', 'Rostock', 'Moedas históricas', 1990, 'Coleção numismática da cidade de Rostock', 'Possui moedas que datam da fundação da cidade em 1218').
museu('Technikmuseum Rostock', 'Rostock', 'Tecnologia', 2003, 'Museu dedicado à história tecnológica', 'Possui uma coleção de veículos históricos').

% Wiesbaden
museu('Museum Wiesbaden', 'Wiesbaden', 'Arte e história natural', 1825, 'Principal museu da cidade com coleções diversas', 'Possui a segunda maior coleção de obras de Jawlensky no mundo').
museu('Sammlung Nassauischer Altertümer', 'Wiesbaden', 'Arqueologia', 1821, 'Coleção de antiguidades da região de Nassau', 'Inclui achados desde a Idade da Pedra até o período medieval').
museu('Stadtmuseum am Markt', 'Wiesbaden', 'História urbana', 1987, 'Museu da história da cidade de Wiesbaden', 'Localizado em um edifício histórico na praça do mercado').
museu('Museum für Gegenwartskunst', 'Wiesbaden', 'Arte contemporânea', 1991, 'Museu de arte contemporânea', 'Apresenta principalmente artistas alemães do pós-guerra').
museu('Spielzeugmuseum', 'Wiesbaden', 'Brinquedos', 1987, 'Museu de brinquedos históricos', 'Possui uma coleção de bonecas antigas e casas de bonecas').
museu('Frauenmuseum Wiesbaden', 'Wiesbaden', 'História feminina', 1986, 'Museu dedicado à história e conquistas das mulheres', 'Um dos primeiros museus feministas na Alemanha').
museu('Heimatmuseum Biebrich', 'Wiesbaden', 'História local', 1988, 'Museu sobre o distrito de Biebrich', 'Mostra a história da famosa fábrica de porcelana de Biebrich').
museu('Nerobergbahn-Museum', 'Wiesbaden', 'Trens históricos', 1988, 'Museu sobre o funicular Nerobergbahn', 'O funicular opera desde 1888 usando água como contrapeso').
museu('Dotzheimer Heimatmuseum', 'Wiesbaden', 'História local', 1980, 'Museu sobre o distrito de Dotzheim', 'Documenta a vida rural tradicional na região').
museu('Museum Castellum', 'Wiesbaden', 'Arqueologia romana', 1987, 'Museu sobre o forte romano de Wiesbaden', 'O forte fazia parte do Limes germânico').

% Aachen
museu('Suermondt-Ludwig-Museum', 'Aachen', 'Arte medieval', 1877, 'Museu de arte com ênfase em pintura medieval', 'Possui uma importante coleção de esculturas góticas').
museu('Ludwig Forum für Internationale Kunst', 'Aachen', 'Arte contemporânea', 1991, 'Museu de arte contemporânea internacional', 'Localizado em uma antiga fábrica de guarda-chuvas').
museu('Couven-Museum', 'Aachen', 'Arte decorativa', 1929, 'Museu de artes decorativas do século XVIII', 'Apresenta interiores históricos em uma casa burguesa').
museu('Internationales Zeitungsmuseum', 'Aachen', 'Jornais históricos', 1931, 'Museu internacional da imprensa', 'Possui jornais desde o século 16').
museu('Centre Charlemagne', 'Aachen', 'História da cidade', 2014, 'Museu da história de Aachen', 'Nomeado em homenagem a Carlos Magno').
museu('Museum Burg Frankenberg', 'Aachen', 'História militar', 1961, 'Museu em um castelo histórico', 'O castelo data do século 13').
museu('Kornelimünster Museum', 'Aachen', 'Arte sacra', 1906, 'Museu de arte religiosa', 'Possui relíquias associadas a Carlos Magno').
museu('Museum Zinkhütter Hof', 'Aachen', 'Indústria do zinco', 1996, 'Museu industrial sobre mineração e metalurgia', 'Localizado em uma antiga fundição de zinco').
museu('Tuchwerk Aachen', 'Aachen', 'Indústria têxtil', 2004, 'Museu da indústria de tecidos', 'Aachen foi um importante centro têxtil no século 19').
museu('Spielkartenmuseum', 'Aachen', 'Baralhos históricos', 1968, 'Museu de cartas de jogar históricas', 'Possui mais de 20.000 baralhos de todo o mundo').

museu('Kunsthalle Mannheim', 'Mannheim', 'Arte', 1909, 'Museu de arte moderna e contemporânea com uma impressionante coleção de pinturas e esculturas.', 'O edifício atual foi inaugurado em 2018 e é conhecido por sua arquitetura cubista.').

museu('Technoseum', 'Mannheim', 'Tecnologia', 1990, 'Museu de história tecnológica que mostra a industrialização e inovação técnica no sudoeste da Alemanha.', 'Possui uma réplica funcional da primeira bicicleta inventada por Karl Drais em Mannheim.').

museu('Reiss-Engelhorn-Museen', 'Mannheim', 'Arqueologia e Arte', 1956, 'Complexo museológico com coleções de arqueologia, arte e cultura mundial.', 'Abriga a famosa "Múmia de Mannheim", uma das mais bem preservadas da Europa.').

museu('Stadtmuseum Mannheim', 'Mannheim', 'História da Cidade', 1907, 'Museu dedicado à história e desenvolvimento de Mannheim ao longo dos séculos.', 'Exibe o famoso "Mannheimer Hofklingel", o primeiro sistema de campainha elétrica da cidade.').

museu('Zephyr - Raum für Fotografie', 'Mannheim', 'Fotografia', 2003, 'Espaço dedicado à fotografia contemporânea com exposições temporárias de artistas internacionais.', 'Localizado em uma antiga fábrica transformada em espaço cultural.').

museu('Museum Bassermannhaus für Musik und Kunst', 'Mannheim', 'Música e Arte', 1991, 'Museu dedicado à música e artes visuais, com foco na Escola de Mannheim do século XVIII.', 'Homenageia a famosa "Escola de Mannheim" que revolucionou a música orquestral no século XVIII.').

museu('Marchivum', 'Mannheim', 'Arquivo Histórico', 2018, 'Arquivo municipal e centro de documentação da história de Mannheim.', 'O edifício possui um bunker da Segunda Guerra Mundial integrado em sua estrutura.').

museu('Museum Zeughaus', 'Mannheim', 'História Militar', 1778, 'Museu histórico no edifício do antigo arsenal da cidade, mostrando a história militar da região.', 'O edifício é um dos poucos que sobreviveram à destruição da Segunda Guerra Mundial.').

museu('Schillerhaus Mannheim', 'Mannheim', 'Literatura', 1785, 'Casa-museu onde Friedrich Schiller viveu e escreveu parte de sua obra "Os Bandoleiros".', 'Foi nesta casa que Schiller completou sua famosa peça que revolucionou o teatro alemão.').

museu('Käthe-Kollwitz-Museum Mannheim', 'Mannheim', 'Arte', 1993, 'Museu dedicado à obra da famosa artista expressionista Käthe Kollwitz.', 'Possui a maior coleção de obras de Kollwitz fora de Berlim.').

% Museu 101
museu('Museum Ulm', 'Ulm', 'Arte e história', 1924, 'O Museum Ulm apresenta coleções de arte e história cultural da região.', 'Possui uma das maiores coleções de arte medieval da Alemanha.').

% Museu 102
museu('Edith Stein Museum', 'Breslávia', 'Filosofia', 1998, 'Dedicado à vida e obra da filósofa Edith Stein, canonizada como Santa Teresa Benedita da Cruz.', 'Edith Stein foi uma das primeiras mulheres a obter um doutorado em filosofia na Alemanha.').

% Museu 103
museu('Museum am Dom', 'Würzburg', 'Arte sacra', 2003, 'Museu que exibe arte sacra desde a Idade Média até os tempos modernos.', 'Abriga a escultura "Adam e Eva" de Tilman Riemenschneider.').

% Museu 104
museu('Gutenberg-Museum', 'Mainz', 'História da impressão', 1900, 'Museu dedicado à história da impressão e da escrita, com foco em Johannes Gutenberg.', 'Possui uma reconstrução da oficina de Gutenberg e duas das 48 Bíblias de Gutenberg existentes.').

% Museu 105
museu('Museum der Brotkultur', 'Ulm', 'História do pão', 1955, 'Explora a história cultural do pão e sua importância para a humanidade.', 'O museu tem mais de 18.000 objetos relacionados com a história do pão.').

% Museu 106
museu('Germanisches Nationalmuseum', 'Nuremberg', 'Arte e cultura', 1852, 'Maior museu de história cultural da Alemanha, cobrindo desde a pré-história até o presente.', 'Possui mais de 1,3 milhão de objetos em sua coleção.').

% Museu 107
museu('Museum für Lackkunst', 'Münster', 'Arte em laca', 1993, 'Único museu na Europa dedicado exclusivamente à arte em laca.', 'Apresenta obras de mais de 2.000 anos de história da arte em laca.').

% Museu 108
museu('Marta Herford', 'Herford', 'Design contemporâneo', 2005, 'Museu de arte contemporânea e design com arquitetura de Frank Gehry.', 'O edifício é conhecido como "o Guggenheim da província".').

% Museu 109
museu('Museum Schloss Moyland', 'Bedburg-Hau', 'Arte moderna', 1990, 'Castelo-museu com importante coleção de obras de Joseph Beuys.', 'O castelo tem um fosso e jardins históricos.').

% Museu 110
museu('Museum Ritter', 'Waldenbuch', 'Arte geométrica', 2005, 'Dedicado à arte geométrica, especialmente obras quadradas.', 'Fundado pelos proprietários da fábrica de chocolates Ritter Sport.').

% Museu 111
museu('Kunstmuseum Wolfsburg', 'Wolfsburg', 'Arte contemporânea', 1994, 'Museu de arte contemporânea com ênfase em obras dos séculos XX e XXI.', 'Localizado próximo à fábrica da Volkswagen.').

% Museu 112
museu('Phänomenta', 'Lüdenscheid', 'Ciência interativa', 1996, 'Museu de ciências com exposições interativas sobre fenômenos físicos.', 'Permite que visitantes realizem experimentos práticos.').

% Museu 113
museu('Museum Tuch + Technik', 'Neumünster', 'Têxteis', 2007, 'Museu dedicado à história da produção têxtil e tecnologia relacionada.', 'Mostra máquinas têxteis em funcionamento.').

% Museu 114
museu('Museumsberg Flensburg', 'Flensburg', 'Arte regional', 1876, 'Maior museu de arte e cultura regional de Schleswig-Holstein.', 'Ocupa dois edifícios históricos em uma colina com vista para a cidade.').

% Museu 115
museu('Schleswig-Holstein Landesmuseum', 'Schleswig', 'História e arte', 1877, 'Museu estadual localizado no Castelo Gottorf, com coleções diversas.', 'Abriga o Barco Nydam, um navio viking do século IV.').

% Museu 116
museu('Museum Holstentor', 'Lübeck', 'História medieval', 1950, 'Museu localizado no famoso portão da cidade, dedicado à história de Lübeck.', 'O Holstentor é um dos símbolos mais reconhecidos da Alemanha.').

% Museu 117
museu('Buddenbrookhaus', 'Lübeck', 'Literatura', 1993, 'Dedicado aos escritores Thomas e Heinrich Mann, que viveram na casa.', 'Inspirou o romance "Os Buddenbrooks" de Thomas Mann.').

% Museu 118
museu('Eutiner Landesmuseum', 'Eutin', 'História local', 1938, 'Museu regional que explora a história e cultura da região de Ostholstein.', 'Localizado no antigo palácio dos bispos de Lübeck.').

% Museu 119
museu('Museum der Völker', 'Schwaz', 'Etnografia', 1995, 'Apresenta arte e cultura de povos não-europeus, especialmente da Ásia e África.', 'Fundado pelo fotógrafo e colecionador Gert Chesi.').

% Museu 120
museu('Museu BMW Classic', 'Munique', 'Automóveis históricos', 1973, 'Apresenta a história da BMW através de seus veículos e motores mais importantes.', 'Possui mais de 120 veículos históricos em exposição.').

% Museu 121
museu('Museum Frieder Burda', 'Baden-Baden', 'Arte moderna', 2004, 'Exibe a coleção de arte moderna de Frieder Burda, com obras de Picasso a Baselitz.', 'O edifício foi projetado por Richard Meier.').

% Museu 122
museu('Villa Merkel', 'Esslingen', 'Arte contemporânea', 1976, 'Galeria de arte contemporânea localizada em uma vila do século XIX.', 'Realiza exposições temporárias de artistas internacionais.').

% Museu 123
museu('Kunsthalle Emden', 'Emden', 'Arte moderna', 1986, 'Museu de arte fundado pelo cartunista Henri Nannen, com obras do século XX.', 'Possui uma coleção de expressionismo alemão e arte pós-guerra.').

% Museu 124
museu('Museum Küppersmühle', 'Duisburg', 'Arte moderna', 1999, 'Grande museu de arte moderna no interior de um antigo moinho industrial.', 'Parte do complexo do Porto Interior de Duisburg.').

% Museu 125
museu('Lehmbruck Museum', 'Duisburg', 'Esculturas', 1964, 'Dedicado principalmente à obra de Wilhelm Lehmbruck e escultura moderna.', 'O edifício é considerado um marco da arquitetura museológica.').

% Museu 126
museu('Museum Insel Hombroich', 'Neuss', 'Arte e natureza', 1987, 'Combina arte, arquitetura e natureza em um parque com pavilhões de exposição.', 'Os visitantes podem tocar em todas as obras de arte.').

% Museu 127
museu('Max Ernst Museum', 'Brühl', 'Surrealismo', 2005, 'Dedicado ao artista surrealista Max Ernst, nascido em Brühl.', 'Localizado perto dos famosos palácios Augustusburg e Falkenlust.').

% Museu 128
museu('Arp Museum', 'Rolandseck', 'Arte moderna', 2007, 'Apresenta obras de Hans Arp e Sophie Taeuber-Arp, além de exposições temporárias.', 'Parte do museu está em uma estação ferroviária histórica.').

% Museu 129
museu('Museum Sinclair-Haus', 'Bad Homburg', 'Arte e natureza', 1982, 'Explora as relações entre arte, ciência e natureza através de exposições temporárias.', 'Foi originalmente uma casa particular do século XVIII.').

% Museu 130
museu('Museum Wiesbaden', 'Wiesbaden', 'Arte e história natural', 1825, 'Museu estadual com coleções de arte, história natural e antiguidades.', 'Possui a maior coleção de obras de Alexej von Jawlensky.').

% Museu 131
museu('Museum für Konkrete Kunst', 'Ingolstadt', 'Arte concreta', 1990, 'Dedicado à arte concreta e construtivista do século XX.', 'Único museu na Alemanha especializado neste gênero artístico.').

% Museu 132
museu('Deutsches Medizinhistorisches Museum', 'Ingolstadt', 'História da medicina', 1973, 'Apresenta a história da medicina desde a antiguidade até os dias atuais.', 'Localizado no antigo prédio da faculdade de medicina de Ingolstadt.').

% Museu 133
museu('Museum Quintana', 'Künzing', 'Arqueologia romana', 1998, 'Museu arqueológico com foco no período romano na região.', 'Construído no local de um antigo forte romano.').

% Museu 134
museu('RömerMuseum Kastell Boiotro', 'Passau', 'Arqueologia romana', 2002, 'Apresenta as descobertas arqueológicas do forte romano Boiotro.', 'O forte foi construído por volta de 280 d.C.').

% Museu 135
museu('Ostdeutsche Galerie', 'Regensburg', 'Arte moderna', 1970, 'Museu de arte com foco em artistas das antigas regiões alemãs do leste.', 'Possui obras de Lovis Corinth, Otto Mueller e outros.').

% Museu 136
museu('Domschatzmuseum', 'Regensburg', 'Arte sacra', 1975, 'Exibe o tesouro da Catedral de Regensburg, com objetos litúrgicos medievais.', 'Contém peças de ourivesaria desde o século X.').

% Museu 137
museu('Walhalla', 'Donaustauf', 'Memorial histórico', 1842, 'Panteão neoclássico que homenageia personalidades importantes da história alemã.', 'Encomendado pelo rei Luís I da Baviera.').

% Museu 138
museu('Museum der Bayerischen Könige', 'Hohenschwangau', 'História real', 2011, 'Dedicado à história da dinastia Wittelsbach, reis da Baviera.', 'Localizado perto dos castelos de Neuschwanstein e Hohenschwangau.').

% Museu 139
museu('Fugger und Welser Erlebnismuseum', 'Augsburgo', 'História comercial', 2014, 'Explora a história das famílias Fugger e Welser, importantes banqueiros do Renascimento.', 'Augsburgo foi um importante centro financeiro no século XVI.').

% Museu 140
museu('Brecht-Weigel-Museum', 'Berlim', 'Literatura', 1998, 'Museu dedicado ao dramaturgo Bertolt Brecht e à atriz Helene Weigel.', 'Localizado na última residência do casal em Berlim Oriental.').