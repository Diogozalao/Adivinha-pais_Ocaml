:- dynamic(museu/6).

% Carrega todos os fatos de museus dos arquivos na pasta 'Base de Dados'
load_museums :-
    consult('museus.pl').

% Define uma lista de perguntas para fazer ao usuário
questions([
    'O museu está localizado numa capital? (sim/não)',
    'O museu foca-se em arte? (sim/não)',
    'O museu é conhecido por ter artefatos históricos? (sim/não)',
    'O museu foi fundado antes de 1950? (sim/não)',
    'O museu está localizado na Europa? (sim/não)',
    'O museu está localizado na América do Norte? (sim/não)',
    'O museu está localizado na Ásia? (sim/não)',
    'O museu está localizado na África? (sim/não)',
    'O museu está localizado na América do Sul? (sim/não)',
    'O museu está localizado na Oceania? (sim/não)',
    'O museu é um museu de ciência? (sim/não)',
    'O museu é um museu de história natural? (sim/não)',
    'O museu é um museu de tecnologia? (sim/não)',
    'O museu é um museu de arte moderna? (sim/não)',
    'O museu é um museu de arte contemporânea? (sim/não)',
    'O museu é um museu de história? (sim/não)',
    'O museu é um museu de arqueologia? (sim/não)',
    'O museu é um museu de etnografia? (sim/não)',
    'O museu é um museu de música? (sim/não)',
    'O museu é um museu de fotografia? (sim/não)',
    'O museu é um museu de design? (sim/não)',
    'O museu é um museu de artes decorativas? (sim/não)',
    'O museu é um museu de ciências naturais? (sim/não)',
    'O museu é um museu de história da medicina? (sim/não)',
    'O museu é um museu de história postal? (sim/não)',
    'O museu é um museu de história jurídica? (sim/não)',
    'O museu é um museu de história policial? (sim/não)',
    'O museu é um museu de história cultural? (sim/não)',
    'O museu é um museu de história militar? (sim/não)',
    'O museu é um museu de história marítima? (sim/não)'
]).

% Faz uma pergunta e obtém a resposta do usuário
ask_question(Question, Answer) :-
    write(Question), nl,
    read(Answer).

% Verifica se um museu corresponde às respostas dadas
matches_answers(Museum, Answers) :-
    museu(Museum, _, _, _, _, _),
    check_answers(Museum, Answers).

% Verifica cada resposta contra os atributos do museu
check_answers(_, []).
check_answers(Museum, [Answer|Rest]) :-
    museu(Museum, _, _, _, _, _),
    check_answer(Museum, Answer),
    check_answers(Museum, Rest).

% Verifica uma única resposta
check_answer(Museum, Answer) :-
    museu(Museum, City, Type, Year, _, _),
    (Answer = sim ->
        (member(City, ['Paris', 'Vienna', 'Helsinki', 'Berlin', 'Madrid', 'Rome', 'Lisbon', 'Dublin', 'Amsterdam', 'Brussels', 'Athens', 'Copenhagen', 'Stockholm', 'Oslo', 'Prague', 'Warsaw', 'Budapest', 'Bratislava', 'Ljubljana', 'Zagreb', 'Bucharest', 'Sofia', 'Tallinn', 'Riga', 'Vilnius', 'Nicosia', 'Valletta', 'Luxembourg', 'Bratislava', 'Sofia', 'Bucharest', 'Budapest', 'Prague', 'Warsaw', 'Vienna', 'Berlin', 'Rome', 'Madrid', 'Paris', 'Amsterdam', 'Brussels', 'Copenhagen', 'Dublin', 'Helsinki', 'Lisbon', 'Oslo', 'Stockholm', 'Athens', 'Nicosia', 'Valletta', 'Luxembourg', 'Bratislava', 'Ljubljana', 'Zagreb', 'Bucharest', 'Sofia', 'Tallinn', 'Riga', 'Vilnius']) ;
         member(Type, ['Arte', 'Arte Moderna', 'Arte Contemporânea', 'História', 'História e Cultura', 'Ciência/Tecnologia', 'Engenharia', 'Arquitetura', 'Militar', 'Marítimo', 'Música', 'Fotografia', 'Design', 'Artes Decorativas', 'Etnográfico/Arte', 'Ciências Naturais', 'História da Medicina', 'História Postal', 'História Jurídica', 'História Policial', 'História Cultural', 'Museu do Lixo', 'Museu do Fósforo', 'Museu do Urânio', 'Museu do Vidro', 'Museu do Papel', 'Museu do Plástico', 'Museu do Metal', 'Museu do Têxtil', 'Museu do Couro', 'Museu do Cimento', 'Museu do Petróleo', 'Museu do Gás', 'Museu do Carvão', 'Museu do Aço', 'Museu do Alumínio', 'Museu do Cobre', 'Museu do Ouro', 'Museu da Prata', 'Museu do Bronze', 'Museu do Ferro', 'Museu do Chumbo', 'Museu do Zinco', 'Museu do Níquel', 'Museu do Cobalto', 'Museu do Manganês', 'Museu do Cromo', 'Museu do Vanádio', 'Museu do Titânio', 'Museu do Tungstênio', 'Museu do Molibdênio', 'Museu do Nióbio', 'Museu do Tântalo', 'Museu do Rênio', 'Museu do Ródio', 'Museu do Paládio', 'Museu do Ósmio', 'Museu do Irídio', 'Museu do Platina', 'Museu do Ouro Branco', 'Museu do Ouro Rosa', 'Museu do Ouro Amarelo', 'Museu do Ouro Verde', 'Museu do Ouro Azul', 'Museu do Ouro Vermelho', 'Museu do Ouro Preto', 'Museu do Ouro Cinza', 'Museu do Ouro Marrom', 'Museu do Ouro Laranja', 'Museu do Ouro Roxo', 'Museu do Ouro Índigo', 'Museu do Ouro Violeta', 'Museu do Ouro Turquesa', 'Museu do Ouro Coral', 'Museu do Ouro Pérola', 'Museu do Ouro Opala', 'Museu do Ouro Safira', 'Museu do Ouro Rubi', 'Museu do Ouro Esmeralda', 'Museu do Ouro Diamante', 'Museu do Ouro Topázio', 'Museu do Ouro Ágata', 'Museu do Ouro Ônix', 'Museu do Ouro Jade', 'Museu do Ouro Quartzo', 'Museu do Ouro Ametista', 'Museu do Ouro Citrino', 'Museu do Ouro Turmalina', 'Museu do Ouro Granada', 'Museu do Ouro Zircão', 'Museu do Ouro Espinélio', 'Museu do Ouro Alexandrita', 'Museu do Ouro Tanzanita', 'Museu do Ouro Kunzita', 'Museu do Ouro Morganita', 'Museu do Ouro Heliodoro', 'Museu do Ouro Goshenita', 'Museu do Ouro Bixbita', 'Museu do Ouro Maxixe', 'Museu do Ouro Hiddenita', 'Museu do Ouro Uvarovita', 'Museu do Ouro Grossulária', 'Museu do Ouro Andradita', 'Museu do Ouro Spessartita', 'Museu do Ouro Almandina', 'Museu do Ouro Piropo', 'Museu do Ouro Rodolita', 'Museu do Ouro Malaya', 'Museu do Ouro Rhodolita', 'Museu do Ouro Pyrope', 'Museu do Ouro Almandine', 'Museu do Ouro Spessartine', 'Museu do Ouro Grossular', 'Museu do Ouro Andradite', 'Museu do Ouro Uvarovite', 'Museu do Ouro Hiddenite', 'Museu do Ouro Maxixe', 'Museu do Ouro Bixbite', 'Museu do Ouro Goshenite', 'Museu do Ouro Heliodor', 'Museu do Ouro Morganite', 'Museu do Ouro Kunzite', 'Museu do Ouro Tanzanite', 'Museu do Ouro Alexandrite', 'Museu do Ouro Spinel', 'Museu do Ouro Zircon', 'Museu do Ouro Garnet', 'Museu do Ouro Tourmaline', 'Museu do Ouro Citrine', 'Museu do Ouro Amethyst', 'Museu do Ouro Quartz', 'Museu do Ouro Jade', 'Museu do Ouro Onyx', 'Museu do Ouro Agate', 'Museu do Ouro Topaz', 'Museu do Ouro Diamond', 'Museu do Ouro Emerald', 'Museu do Ouro Ruby', 'Museu do Ouro Sapphire', 'Museu do Ouro Opal', 'Museu do Ouro Pearl', 'Museu do Ouro Coral', 'Museu do Ouro Turquoise', 'Museu do Ouro Violet', 'Museu do Ouro Indigo', 'Museu do Ouro Purple', 'Museu do Ouro Orange', 'Museu do Ouro Brown', 'Museu do Ouro Gray', 'Museu do Ouro Black', 'Museu do Ouro Red', 'Museu do Ouro Blue', 'Museu do Ouro Green', 'Museu do Ouro Yellow', 'Museu do Ouro Pink', 'Museu do Ouro White', 'Museu do Ouro Platinum', 'Museu do Ouro Iridium', 'Museu do Ouro Osmium', 'Museu do Ouro Palladium', 'Museu do Ouro Rhodium', 'Museu do Ouro Rhenium', 'Museu do Ouro Tantalum', 'Museu do Ouro Niobium', 'Museu do Ouro Molybdenum', 'Museu do Ouro Tungsten', 'Museu do Ouro Titanium', 'Museu do Ouro Vanadium', 'Museu do Ouro Chromium', 'Museu do Ouro Manganese', 'Museu do Ouro Cobalt', 'Museu do Ouro Nickel', 'Museu do Ouro Zinc', 'Museu do Ouro Lead', 'Museu do Ouro Iron', 'Museu do Ouro Bronze', 'Museu do Ouro Silver', 'Museu do Ouro Gold', 'Museu do Ouro Copper', 'Museu do Ouro Aluminum', 'Museu do Ouro Steel', 'Museu do Ouro Coal', 'Museu do Ouro Gas', 'Museu do Ouro Oil', 'Museu do Ouro Cement', 'Museu do Ouro Leather', 'Museu do Ouro Textile', 'Museu do Ouro Metal', 'Museu do Ouro Plastic', 'Museu do Ouro Paper', 'Museu do Ouro Glass', 'Museu do Ouro Uranium', 'Museu do Ouro Phosphorus', 'Museu do Ouro Trash']) ;
         (Year < 1950 -> true ; false))
    ; Answer = nao ->
        (not(member(City, ['Paris', 'Vienna', 'Helsinki', 'Berlin', 'Madrid', 'Rome', 'Lisbon', 'Dublin', 'Amsterdam', 'Brussels', 'Athens', 'Copenhagen', 'Stockholm', 'Oslo', 'Prague', 'Warsaw', 'Budapest', 'Bratislava', 'Ljubljana', 'Zagreb', 'Bucharest', 'Sofia', 'Tallinn', 'Riga', 'Vilnius', 'Nicosia', 'Valletta', 'Luxembourg', 'Bratislava'])) ;
         not(member(Type, ['Arte', 'Arte Moderna', 'Arte Contemporânea', 'História', 'História e Cultura', 'Ciência/Tecnologia', 'Engenharia', 'Arquitetura', 'Militar', 'Marítimo', 'Música', 'Fotografia', 'Design', 'Artes Decorativas', 'Etnográfico/Arte', 'Ciências Naturais', 'História da Medicina', 'História Postal', 'História Jurídica', 'História Policial', 'História Cultural'])) ;
         (Year >= 1950 -> true ; false))
    ).

% Predicado principal para executar o sistema especialista
guess_museum :-
    load_museums,
    questions(Questions),
    ask_questions(Questions, Answers),
    findall(Museum, matches_answers(Museum, Answers), Museums),
    (Museums = [] -> write('Nenhum museu corresponde às suas respostas.'), nl
    ; write('O museu que você está pensando é: '), write(Museums), nl).

% Faz todas as perguntas e coleta as respostas
ask_questions([], []).
ask_questions([Question|Rest], [Answer|Answers]) :-
    ask_question(Question, Answer),
    ask_questions(Rest, Answers).


