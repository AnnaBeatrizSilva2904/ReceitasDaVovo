-- Insercao automatica dos dados apos Hibernate criar as tabelas (PostgreSQL).
-- Rode depois de criar as tabelas com JPA/Code First.
BEGIN;
-- Dados importados dos dois arquivos TXT anexados.
-- True/false copiados da seção OBRIGATÓRIOS/OPCIONAIS, sem IA.
-- ``quantidade_original`` preserva a linha completa do TXT (nome, quantidade e notas).
-- receitas: 120 linhas
INSERT INTO receitas (id, nome, categoria, imagem, modo_preparo) VALUES
(1, 'Bolo formigueiro', 'DOCE', '13(1).png', '1. Bata bem as gemas com o açúcar e a margarina até ficar esbranquiçado;
2. Acrescente o leite e os ingredientes secos e misture;
3. Junte as claras delicadamente e o chocolate granulado, misturando sem bater;
4. Coloque em uma assadeira untada e enfarinhada;
5. Leve ao forno médio por 35 minutos.'),
(2, 'Bolo de milho', 'DOCE', '4(2).png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Pegue uma assadeira e unte com óleo ou margarina;
3. Coloque a massa na assadeira e leve para assar.'),
(3, 'Bolo de milho', 'DOCE', '5(1).png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Pegue uma assadeira e unte com óleo ou margarina;
3. Coloque a massa na assadeira e leve para assar.'),
(4, 'Bolo de fubá', 'DOCE', '6(1).png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Pegue uma assadeira e unte com óleo ou margarina;
3. Coloque a massa na assadeira e leve para assar.'),
(5, 'Bolo da Cris', 'DOCE', '7(1).png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Pegue uma assadeira e unte com óleo ou margarina;
3. Coloque a massa na assadeira e leve para assar.'),
(6, 'Bolo de fubá', 'DOCE', '8(1).png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Pegue uma assadeira e unte com óleo ou margarina;
3. Coloque a massa na assadeira e leve para assar.'),
(7, 'Bolo de laranja', 'DOCE', '9(1).png', '1. Bata as claras em neve e as gemas;
2. Adicione os outros ingredientes para fazer a massa;
3. Unte uma assadeira com manteiga;
4. Adicione a massa e coloque para assar.'),
(8, 'Massa de bolo', 'DOCE', '10(1).png', '1. Bata as claras em neve e as gemas;
2. Adicione os outros ingredientes (menos a farinha) para fazer a massa;
3. Adicione a farinha e por último o fermento;
4. Leve para assar em uma forma untada.'),
(9, 'Bolo gelado', 'DOCE', '11(1).png', '1. Corte o bolo em fatias e coloque em uma assadeira;
2. Em uma panela adicione o leite, o leite condensado e o creme de leite, depois adicione as 4 colheres de maisena e misture;
3. Corte o pêssego em pedaços pequenos e arrume sobre o bolo, cortando uma camada de bolo, adicionando o pêssego e o creme.'),
(10, 'Bolo de fécula', 'DOCE', '12(1).png', '1. Misturar a margarina e o açúcar até virar um creme esbranquiçado;
2. Depois juntar todo o pacote de fécula, com o fermento;
3. Bata mais um pouco;
4. Adicione o leite e a farinha de trigo na mistura;
5. Bata bem até ficar uma mistura homogênea;
6. Unte uma assadeira e leve para assar.'),
(11, 'Bolo de mandioca', 'DOCE', '23.png', '1. Misture todos os ingredientes e amasse com as mãos.
2. Leve a massa para uma assadeira untada e leve para assar.'),
(12, 'Bolo de banana', 'DOCE', '14(1).png', '1. Bata bem a margarina com o açúcar e junte os ovos e a baunilha sem parar de bater.
2. Acrescente a farinha aos poucos alternando com a banana.
3. Coloque em uma assadeira untada e enfarinhada e leve ao forno médio por 20 minutos.'),
(13, 'Pão de Ló', 'DOCE', '15.png', '1. Bata as claras em neve até ficar bem consistente.
2. Acrescente o açúcar e as gemas, bata bem.
3. Juntamente coloque a farinha de trigo e o fermento continue batendo.
4. Aos poucos acrescente a água quente até ficar uma massa homogênea.
5. Despeje a massa em uma forma untada e enfarinhada, depois leve para assar ao forno 180 °C por 30 a 40 minutos, aproximadamente.'),
(14, 'Bolo de fubá cremoso', 'DOCE', '16.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Pegue uma assadeira e unte com óleo ou margarina.
3. Coloque a massa na assadeira e leve para assar.'),
(15, 'Bolo de cenoura', 'DOCE', '17.png', 'Massa:
1. Corte a cenoura e coloque no liquidificador.
2. Adicione os outros ingredientes e bata até ficar uma massa homogênea.
3. Unte uma assadeira, despeje a massa e leve para assar.
Cobertura:
1. Adicione todos os ingredientes em uma panela.
2. Leve ao fogo e deixe cozinhar até levantar fervura.
3. Coloque a cobertura no bolo e sirva.'),
(16, 'Bolo de laranja com casca', 'DOCE', '18.png', 'Massa:
1. Bater a laranja em cubo, óleo e os ovos no liquidificador.
2. Passe a massa para a batedeira e acrescente 2 xícaras de farinha e o fermento.
3. Unte uma assadeira com óleo ou manteiga e passe a massa para a forma, leve para assar até dourar.
Cobertura:
1. Em uma panela coloque o suco de 2 laranjas mais 1 xícara de açúcar e ferva.'),
(17, 'Bolo de mandioca com goiabada', 'DOCE', '19.png', '1. Bata o açúcar com a manteiga até branquear.
2. Bata as claras em neve e junte as gemas uma a uma.
3. Acrescente aos poucos a mistura da manteiga com o açúcar.
4. Coloque o coco ralado, a mandioca e o sal na mistura e após bater adicione o fermento em pó.
5. Mexa novamente e coloque a mistura em uma forma untada com manteiga e polvilhada com farinha.
6. Adicione metade da massa na forma e adicione a goiabada na massa.
7. Coloque o resto da massa na assadeira e leve para assar.'),
(18, 'Bolo toalha felpuda', 'DOCE', '20(1).png', 'Massa:
1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Pegue uma assadeira e unte com óleo ou margarina.
3. Coloque a massa na assadeira e leve para assar.
Calda:
1. Misture todos os ingredientes em uma panela e leve ao fogo até levantar fervura.
2. Despeje a calda no bolo ainda quente.'),
(19, 'Bolo de farinha de milho', 'DOCE', '21(3).png', '1. Bata as claras em neve e acrescente os outros ingredientes, deixe o fermento por último.
2. Unte uma assadeira e leve para assar.'),
(20, 'Delícias de mandioca', 'DOCE', '22(1).png', '1. Bata as claras em neve e coloque na geladeira.
2. Bata bem a margarina com as gemas e o açúcar até formar um creme.
3. Acrescente a mandioca ralada, o suco de maracujá, o sal e o fermento.
4. Misture delicadamente as claras em neve.
5. Unte uma assadeira com margarina, despeje a massa e leve ao forno preaquecido até que fique firme.'),
(21, 'Danete', 'DOCE', '33.png', '1. Leve o Nescau, o leite, o leite condensado e a Maisena ao fogo e mexa até engrossar;
2. Depois de o creme estar frio, acrescentar ½ xícara de açúcar e 1 lata de creme de leite;
3. Bater bem separado para misturar o creme e o leite;
4. Em seguida, bater tudo na batedeira e levar à geladeira.'),
(22, 'Torta de maçã - massa', 'DOCE', '24.png', '1. Em uma tigela grande, misture o açúcar, a manteiga e os ovos. Trabalhe essa mistura com as mãos ou com um fouet até obter um creme levemente homogêneo;
2. Peneire e adicione a farinha de trigo e o fermento;
3. Comece a amassar a mistura com as pontas dos dedos. A massa deve ficar esfarelenta no início;
4. Continue a amassar. O calor das mãos ajudará. Se a massa não se unir ou estiver muito quebradiça, adicione o leite (pouco a pouco, em colheradas) até que a massa fique lisa, macia e dê o ponto de enrolar;
5. Forre uma assadeira com a massa e leve para assar até dourar a massa.'),
(23, 'Torta de maçã - recheio', 'DOCE', '25.png', '1. Leve todos os ingredientes (menos a maçã) em uma panela;
2. Leve a panela ao fogo médio, mexendo sempre e sem parar. É crucial mexer o fundo da panela para que o creme não grude e nem empelote;
3. Continue cozinhando até que o creme engrosse e comece a borbulhar levemente. Quando ele estiver na consistência de um mingau denso, retire do fogo;
4. Coloque o creme na torta já assada e decore com as fatias de maçãs.'),
(24, 'Torta marmorizada - massa', 'DOCE', '26.png', '1. Junte a farinha com o açúcar e as amêndoas;
2. Misture a manteiga e a gema até obter uma massa fácil de moldar;
3. Forre os lados e o fundo de uma assadeira para torta de 25 cm de diâmetro, untada e enfarinhada;
4. Asse em forno pré-aquecido a 180°C por meia hora ou até ficar dourada;
5. Deixe a torta esfriar e desenforme.'),
(25, 'Torta marmorizada - recheio', 'DOCE', '27.png', '1. Ferva o leite com a baunilha;
2. Bata bem as gemas com o açúcar e despeje o leite fervente por cima e continue batendo;
3. Leve a mistura em banho maria até engrossar ligeiramente;
4. Deixe a gelatina de molho em 3 colheres de sopa de água fria e junte ao creme quente;
5. Divida este creme em 2 partes iguais;
6. Junte em uma das partes o chocolate Laka e no outro o chocolate meio amargo, mexendo até dissolvê-los;
7. Para rechear a torta, despeje os dois cremes já frios ao mesmo tempo para obter o efeito marmorizado.'),
(26, 'Príncipe negro', 'DOCE', '28.png', '1. Misture os ovos batidos com o açúcar e o coco, leve ao fogo mexendo sempre até que desprenda facilmente da panela;
2. Passe para um prato grande e deixe esfriar;
3. Pique a cobertura de chocolate ao leite e “tempere-a” para banhar bombons;
4. Enrole a massa de coco em bolinhas e passe-as uma a uma na cobertura de chocolate;
5. Coloque os bombons em uma folha de papel manteiga ou alumínio e deixe secar.'),
(27, 'Bombons', 'DOCE', '29.png', '1. Misture o leite condensado, o leite em pó, o nescau, a manteiga e o açúcar;
2. Leve ao fogo até desgrudar do fundo da panela e deixe esfriar;
3. Faça bolinhas e coloque em forminhas para servir.'),
(28, 'Docinho de queijo', 'DOCE', '30.png', '1. Leve todos os ingredientes ao fogo médio, mexendo sempre, assim que começar a soltar da panela está pronto;
2. Retire da panela e coloque em um prato untado com margarina, deixe esfriar, faça bolinhas e passe no coco ou no açúcar fino, coloque em forminhas.'),
(29, 'Iogurte de frutas', 'DOCE', '31.png', '1. Dissolva a gelatina em ¼ xícara (chá) de água fria;
2. Reserve o leite e deixe morno;
3. Acrescente o copo de iogurte e a gelatina já dissolvida ao leite morno;
4. Tampe e deixe descansar por 3 horas;
5. Leve para a geladeira;
6. Acrescente o açúcar, misture bem e sirva.'),
(30, 'Danone', 'DOCE', '32.png', '1. Ferver 1 litro e meio de leite.
2. Deixar amornar.
3. Juntar 1 copinho de Danone sabor morango e deixar coalhar.
4. Depois de coalhado, bater no liquidificador com uma lata de leite condensado e uma caixa de gelatina sabor morango dissolvida em 1 copo de água fervente.
5. Pôr no congelador por duas horas.'),
(31, 'Pudim de leite', 'DOCE', '43.png', '1. Coloque o açúcar numa panela e leve ao fogo, mexendo sempre até caramelizar totalmente.
2. Junte então ½ xícara (chá) de água e dissolva o caramelo.
3. Mantenha o fogo baixo até formar uma calda grossa.
4. Despeje-a numa fôrma para pudim e reserve.
5. Coloque no liquidificador o leite, os ovos e o Leite Moça e bata bem.
6. Despeje os ingredientes batidos na fôrma caramelizada.
7. Cubra com papel alumínio.
8. Cozinhe em banho-maria por 1 hora e 30 minutos.'),
(32, 'Pudim de leite ninho', 'DOCE', '34.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Pegue uma forma e caramelize o açúcar.
3. Coloque a mistura na assadeira e leve para assar em banho maria.'),
(33, 'Pudim de milho verde', 'DOCE', '35.png', '1. Bata todos os ingredientes no liquidificador em duas vezes até ficar uma mistura homogênea.
2. Pegue uma forma e caramelize o açúcar.
3. Coloque a mistura na assadeira e leve para assar em banho maria.'),
(34, 'Pudim de leite condensado', 'DOCE', '36.png', '1. Bater os ingredientes (menos o açúcar) no liquidificador até ficar espumoso.
2. Despejar a massa numa forma redonda de pudim.
3. Cozinhar em banho-maria com a forma dentro de uma panela com água por 40 minutos.
4. Colocar na geladeira e servir com a calda.'),
(35, 'Pudim de leite ninho', 'DOCE', '37.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Pegue uma forma e caramelize o açúcar.
3. Coloque a mistura na assadeira e leve para assar em banho maria.'),
(36, 'Pudim de coco', 'DOCE', '38.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Pegue uma forma e caramelize o açúcar.
3. Coloque a mistura na assadeira e leve para assar em banho maria por 1 hora.
4. Espere esfriar para desenformar.'),
(37, 'Pudim gelado', 'DOCE', '39.png', '1. Dissolva 1 caixa de maria mole em 1 copo de água fervida.
2. Bata no liquidificador.
3. Depois de bater, coloque 2 ovos, 1 lata de leite condensado, 1 lata de creme de leite, 1 lata de leite de vaca e 1 vidro de leite de coco.
4. Coloque a mistura na assadeira e leve para assar em banho maria por 1 hora.
5. Espere esfriar para desenformar.'),
(38, 'Pudim de coco', 'DOCE', '40.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Coloque a mistura na assadeira e leve para assar em banho maria por 1 hora.
3. Espere esfriar para desenformar.'),
(39, 'Pudim de arroz e laranja', 'DOCE', '41.png', '1. Caramelize uma forma para pudim com o açúcar e reserve.
2. Cozinhe o arroz em um litro de água junto com a casca de laranja, até secar.
3. Depois de cozido, retire a casca de laranja e bata o arroz no liquidificador com o Leite Moça, o suco de laranja e os ovos.
4. Retire do liquidificador, acrescente a laranja cristalizada e misture.
5. Despeje na forma caramelizada e cubra com papel alumínio.
6. Asse o pudim em forno médio em banho maria por 30 minutos.'),
(40, 'Pudim de pão', 'DOCE', '42.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Em uma forma própria para pudim derreta o açúcar para fazer a calda, espere endurecer um pouco e coloque o líquido que está no liquidificador.
3. Leve ao fogo por uns 35 minutos ou até você enfiar um garfo e ele sair limpo.'),
(41, 'Pão de coco', 'DOCE', '53.png', '1. Faça a massa e deixe descansar por 15 minutos.
2. Enquanto isso, faça o recheio com 100 gramas de margarina e 2 xícaras de açúcar.
3. Levar ao fogo para amolecer (o recheio).
4. Abra a massa (não muito fina), coloque o recheio e polvilhe com coco.
5. Enrole como rocambole e corte na largura (espessura) de dois dedos.
6. Levar a assar em forno quente.
7. Faça uma mistura de 1 ½ copo de leite e 3 xícaras de açúcar refinado, jogue por cima (das fatias) e levar ao forno para ficar cremoso.'),
(42, 'Pudim de maria mole', 'DOCE', '44.png', '1. Dissolva a maria mole em uma xícara de água quente;
2. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
3. Coloque a mistura na assadeira e leve ao congelador.'),
(43, 'Suco de mandioca', 'DOCE', '45.png', '1. Cozinhe a mandioca até ficar macia;
2. Bata no liquidificador com o leite em pó, a água e o açúcar;
3. Leve para gelar antes de servir.'),
(44, 'Capuccino cremoso', 'DOCE', '46.png', '1. Leve o creme de leite ao banho-maria. Apague o fogo antes que a água ferva;
2. Junte os tijolinhos de chocolate picados e mexa delicadamente até formar um creme liso e uniforme;
3. Coloque 3 colheres de sopa desse creme em canecas aquecidas e despeje por cima as 4 xícaras de café forte e bem quente;
4. Coloque a ½ xícara de conhaque em uma concha e leve ao fogo até aquecer;
5. Distribua o conhaque ainda quente nas canecas e sirva.'),
(45, 'Pão Russo Doce', 'DOCE', '47.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Coloque em uma tigela e depois coloque a farinha até dar o ponto, nem duro nem mole;
3. Deixe descansar (crescer).
4. Faça bolinhas e deixe crescer novamente;
5. Leve para assar.'),
(46, 'Sonho de padaria', 'DOCE', '48.png', '1. Dissolva o fermento com o leite morno, depois coloque o açúcar e os demais ingredientes;
2. Sove a massa até que fique sem grudar nas mãos;
3. Faça bolinhas do tamanho que preferir e deixe a massa crescer por mais ou menos 1 hora;
4. Após isso, frite em óleo quente e recheie.'),
(47, 'Rocambole doce', 'DOCE', '49.png', '1. Bata as claras em neve deixando-as bem firmes. Desligue a batedeira. Acrescente as gemas e mexa delicadamente, de preferência com um fuê;
2. Em seguida acrescente o açúcar sempre mexendo delicadamente e por último adicione a farinha e o fermento;
3. Unte uma forma retangular e despeje a massa;
4. Depois de assado coloque a massa em um pano de prato seco corte as beiradas, espalhe o recheio e enrole com a ajuda do pano de prato.'),
(48, 'Rosca recheada', 'DOCE', '50.png', '1. Misture todos os ingredientes e adicione a farinha até dar o ponto
2. Passe a massa no cilindro;
3. Reparta a massa ao meio;
4. Abra a massa com o rolo e recheie;
5. Pincele a massa com gema de ovo e coloque para assar.'),
(49, 'Panetone', 'DOCE', '51.png', '1. Bata em creme as gemas e o palmix;
2. Acrescente o sal, alterne a água e a farinha de trigo aos poucos, sempre batendo;
3. Bata até soltar totalmente da bacia;
4. Deixe descansar cerca de 30 minutos aproximadamente.'),
(50, 'Bom Bocado', 'DOCE', '52.png', '1. Coloque todos os ingredientes no liquidificador;
2. Unte uma assadeira média com margarina ou manteiga e polvilhada com trigo. Leve ao forno para assar;
3. Quando estiver crescido e corado está pronto.'),
(51, 'Biscoito de ameixa', 'DOCE', '61.png', '1. Misture bem todos os ingredientes (menos a ameixa) e amasse até obter uma massa uniforme.
2. Acrescente a ameixa e faça bolinhas.
3. Coloque numa assadeira untada e enfarinhada.
4. Leve ao forno médio por 10 minutos.'),
(52, 'Biscoito amanteigado de laranja', 'DOCE', '62.png', '1. Misture bem os 6 primeiros ingredientes e acrescente os demais.
2. Amasse até soltar das mãos e faça bolinhas pequenas.
3. Coloque bem espaçadas em uma assadeira e leve ao forno médio por 15 minutos.'),
(53, 'Rosquinha de coco', 'DOCE', '63.png', 'Massa da rosquinha:
1. Bater todos os ingredientes no liquidificador, menos a farinha de trigo.
2. Colocar esta mistura em um refratário e ir sovando a massa e adicionando a farinha até formar uma massa homogênea (a massa deverá grudar nas mãos).
3. Deixe crescer por 1 hora.
4. Enrole a massa e deixe crescer por 20 minutos.
5. Unte a forma e leve para assar.
Calda:
1. Levar os ingredientes ao fogo até engrossar.
2. Regar esta calda nas rosquinhas já assadas.'),
(54, 'Nozinhos', 'DOCE', '54.png', '1. Para fazer a massa, junte todos os ingredientes e misture bem.
2. Pegue uma bolinha de massa nas mãos, enrole como um lápis e então dê um nó.
3. Coloque em assadeira untada, deixe crescer 1 hora.
4. Frite em óleo quente, escorra em papel absorvente e reserve.
5. Enquanto isso, para a calda, em uma panela, misture o açúcar e a água, deixe ferver até engrossar um pouco (calda rala).
6. Passe os nozinhos reservados na calda e depois na canela.
7. Deixe secar um pouco e sirva em seguida.'),
(55, 'Mousse de maracujá', 'DOCE', '55.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Coloque a mistura no pirex e leve para geladeira.'),
(56, 'Mousse de chocolate', 'DOCE', '56.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea.
2. Coloque a mistura no pirex e leve para geladeira.'),
(57, 'Mousse de chocolate do Bruno', 'DOCE', '57.png', '1. Bater todos os ingredientes na batedeira durante uns 20 minutos.
2. Depois, colocar numa tigela de sorvetes ou em forminhas.
3. Servir bem gelado.'),
(58, 'Bolacha de nata', 'DOCE', '58.png', '1. Faça uma massa com todos os ingredientes.
2. Unte uma assadeira com óleo ou margarina.
3. Corte a massa em pedaços e leve para assar.'),
(59, 'Enroladinho de goiaba', 'DOCE', '59.png', '1. Misture bem todos os ingredientes (menos a goiabada) e abra a massa.
2. Enrole a massa colocando 1 pedaço de goiabada no meio.
3. Coloque numa assadeira, pincele com gema de ovo e leve para assar.'),
(60, 'Bolachinhas com geleia', 'DOCE', '60.png', '1. Misture os ingredientes e faça bolinhas com um buraquinho no centro.
2. Coloque em uma assadeira untada com manteiga e farinha.
3. Coloque geleia nos buraquinhos.
4. Leve a assar.
5. Deixe por 40 minutos no forno.'),
(61, 'Paçoca', 'DOCE', '64.png', '1. Bata todos os ingredientes no triturador e coloque em uma assadeira.
2. Corte em quadradinhos e sirva.'),
(62, 'Rosquinha de pinga', 'DOCE', '65.png', '1. Misture todos os ingredientes, menos a farinha, dissolvendo bem; vá colocando a farinha de trigo aos poucos até que desgrude das mãos, mas que não fique oleosa.
2. Enrole a massa no formato que quiser, fazendo pequenos biscoitos.
3. Coloque em uma assadeira e leve para assar.'),
(63, 'Sequilhos', 'DOCE', '66.png', '1. Misture o leite condensado, o ovo, a margarina, o sal, o fermento e acrescente aos poucos o amido de milho, mexendo com as mãos até obter uma massa homogênea, no ponto de enrolar. Se quiser, adicione também a baunilha.
2. Deixe descansar por 20 minutos.
3. Modele os sequilhos, achatando-os levemente com um garfo em forma untada de óleo, deixando uma distância entre eles, pois eles crescem.
4. Asse em forno pré-aquecido a 180 °C por 30 minutos ou até dourar levemente.'),
(64, 'Rosquinha', 'DOCE', '67.png', '1. Misture todos os ingredientes da massa, adicionando a farinha aos poucos até obter o ponto de uma massa que dê para enrolar.
2. Modele as rosquinhas e asse.
3. Para a calda: leve 3 copos de açúcar e 3 copos de água ao fogo para engrossar.
4. Depois das rosquinhas estarem todas assadas, coloque o coco ralado e misture-o com a calda, mexendo com uma colher de madeira.'),
(65, 'Queijadinha', 'DOCE', '68.png', '1. Peneire as gemas.
2. Em uma tigela, misture o leite condensado com as gemas já peneiradas até ficar homogêneo.
3. Em seguida, acrescente o queijo e o coco à mistura e mexa novamente.
4. Coloque a massa em forminhas forradas com papel manteiga. O ideal é preencher até 3/4 da capacidade de cada forma.
5. Leve a mistura para assar por 30 minutos.'),
(66, 'Sorvete cremoso', 'DOCE', '69.png', '1. Bata estes componentes durante 1 minuto no liquidificador.
2. Despeje numa vasilha de alumínio e leve ao congelador.
3. Bata este sorvete na batedeira aos poucos, acrescentando uma lata de leite condensado e 1 colher de sobremesa rasa de emulsificante e estabilizante neutro.
4. Bata até conseguir cremosidade.'),
(67, 'Sorvete de coco', 'DOCE', '70.png', '1. Faça a receita básica (Sorvete Cremoso); antes de congelar, coloque 1/2 litro de leite de coco e 4 colheres de coco ralado, batendo para misturar. Depois de batido, coloque em potes plásticos com tampa.'),
(68, 'Sorvete de cereja', 'DOCE', '71.png', '1. Faça a receita básica (Sorvete Cremoso). Depois de gelado e batido, adicione 100 gramas de cerejas picadas.'),
(69, 'Sorvete de morango', 'DOCE', '72.png', '1. Faça a receita básica (Sorvete Cremoso). Depois de gelado e batido, adicione 200 gramas de morangos.'),
(70, 'Canjica com amendoim', 'DOCE', '73.png', '1. Deixe a canjica de molho por 12 horas.
2. Cozinhe a canjica por 40 minutos.
3. Coloque açúcar a gosto.
4. Acrescente o amendoim, passe para uma travessa e polvilhe a canela em pó.'),
(71, 'Risoto à Pie Montesa', 'SALGADO', NULL, '1. Doure a cebola em 2 colheres (sopa) de manteiga e junte o arroz para refogar;
2. Acrescente o presunto picado em cubinhos e adicione os temperos;
3. Tampe a panela e deixe cozinhar em fogo baixo por aproximadamente 30 minutos;
4. Quando estiver cozido e quase seco, junte o queijo parmesão ralado e sirva.'),
(72, 'Manjar branco', 'DOCE', NULL, '1. Bata no liquidificador o leite, o leite condensado, o leite de coco e o amido de milho. Despeje a mistura em uma panela e leve ao fogo;
2. Deixe cozinhar, mexendo sempre, por 20 minutos ou até engrossar;
3. Coloque o creme numa fôrma de anel molhada com água e deixe esfriar por 30 minutos.
4. Leve à geladeira por 1 hora ou até ficar bem firme;
5. Se preferir, adicione 2 colheres (sopa) de coco ralado na preparação do manjar.'),
(73, 'Cobertura de bolo', 'DOCE', NULL, '1. Bata as claras em neve e adicione o açúcar e por fim a manteiga.'),
(74, 'Suspiro', 'DOCE', NULL, '1. Bata as claras em neve e adicione o açúcar aos poucos;
2. Forre uma assadeira com papel alumínio e leve ao forno.'),
(75, 'Leite condensado caseiro', 'DOCE', NULL, '1. Misture tudo e leve ao fogo até engrossar.'),
(76, 'Doce de leite', 'DOCE', NULL, '1. Misture todos os ingredientes em uma panela e leve ao fogo;
2. Deixe cozinhar, mexendo de vez em quando;
3. Assim que a mistura começar a engrossar, mexa e deixe cozinhar até que apareça o fundo da panela;
4. Despeje a mistura sobre mesa ou mármore untada;
5. Espere esfriar e corte em quadradinhos.'),
(77, 'Pé de moleque', 'DOCE', NULL, '1. Adicione o açúcar, a manteiga e o amendoim na panela até dissolver todo o açúcar;
2. Quando começar a formar uma calda, coloque o leite condensado, mexa bem, até soltar do fundo da panela, como brigadeiro;
3. Coloque no tabuleiro untado com margarina;
4. Deixe esfriar e corte em pedaços.'),
(78, 'Creme de abacaxi', 'DOCE', NULL, '1. Leve o abacaxi picado, 5 copos de água e 4 colheres de açúcar ao fogo;
2. Deixe ferver por 20 minutos;
3. Depois de desligado, adicione 1 lata de creme de leite sem o soro, 1 caixa de gelatina sabor abacaxi, 1 xícara de água fervente e 1 xícara de água fria;
4. Despeje tudo e leve ao congelador.'),
(79, 'Rocambole salgado', 'SALGADO', NULL, '1. Coloque a farinha em uma tigela e junte o fermento;
2. Adicione a margarina e o sal e misture até obter uma farofa. Aos poucos acrescente o leite e amasse formando uma bola;
3. Sove até ficar uma massa lisa e que solte das mãos. Se necessário adicione mais 2 colheres (sopa) de farinha. Divida a massa em 2 partes e reserve por 15 minutos;
4. Com ajuda de um rolo abra um retângulo com uma das partes da massa e recheie como preferir;
5. Enrole como rocambole e coloque em uma assadeira;
6. Pincele os rocamboles com as gemas e leve ao forno preaquecido em temperatura média.'),
(80, 'Massa de pizza', 'SALGADO', NULL, '1. Misture o fermento, o sal e o açúcar em um pouco de água morna, até que o fermento esteja completamente dissolvido;
2. Em seguida, vá adicionando a farinha de trigo, o óleo e mexa até criar uma consistência pastosa;
3. Acrescente o restante da farinha de trigo, e a água morna e misture bem;
4. Assim que a massa desgrudar das mãos, deixe crescer por 30 minutos.'),
(81, 'Charutinho de repolho - massa', 'SALGADO', '85.png', '1. Ponha o repolho dentro da água fervendo e deixe por alguns minutos para amolecer as folhas e soltar mais facilmente;
2. Corte o talo e separe cada folha sobre a tábua
3. Em cada folha, coloque uma colherada de recheio e enrole-o prendendo-o bem;
4. Leve ao fogo o óleo com o toucinho frito;
5. Refogue ligeiramente os rolinhos (charutinhos).
6. Junte a mistura dos demais ingredientes (purê de tomate, caldo de carne, sal e pimenta do reino).
7. Deixe cozinhar em fogo baixo por 35 minutos.'),
(82, 'Charutinho de repolho - recheio', 'SALGADO', '86.png', '1. Misture bem todos os ingredientes do recheio amassando-os com as mãos;
2. Reserve o recheio.'),
(83, 'Torta de tomate', 'SALGADO', '87.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Pegue uma assadeira e unte com óleo ou margarina;
3. Coloque a massa na assadeira e coloque o recheio;
4. leve para assar.
RECHEIO DA TORTA
1. Lave os tomates e descasque a cebola;
2. Corte o tomate e a cebola em cubinhos;
3. Coloque as ervilhas e as azeitonas junto com o tomate e a cebola já cortados'),
(84, 'Torta', 'SALGADO', '88.png', '1. Misture todos os ingredientes e vá adicionando a farinha aos poucos até dar o ponto da massa;
2. Em seguida, unte uma forma, adicione a massa e o recheio;
3. Leve ao forno até dourar.
RECHEIO DA TORTA
1. Tempere a carne moída da maneira que desejar ou faça o recheio que preferir'),
(85, 'Torta de frango', 'SALGADO', '89.png', '1. Bata os ingredientes no liquidificador e reserve;
2. Cozinhe o peito de frango e desfie;
3. Corte 4 tomates sem pele e adicione no frango desfiado;
4. Adicione uma lata de ervilha e palmito ao recheio;
5. Pegue uma assadeira e unte com óleo ou manteiga;
6. Adicione a massa e o recheio na assadeira;
7. Leve para assar até dourar.'),
(86, 'Torta de mandioca', 'SALGADO', '90.png', '1. Leve ao fogo uma panela com o óleo e coloque o toucinho;
2. Doure a cebola e o alho junto ao toucinho;
3. Acrescente os talos de agrião e de salsa, coloque o sal, misture e reserve para a massa;
4. Para a massa, bata todos os ingredientes no liquidificador;
5. Coloque metade da massa em uma assadeira untada e enfarinhada, espalhe o recheio e cubra com o restante da massa;
6. Leve para assar em forno médio preaquecido até dourar.'),
(87, 'Torta ligeira', 'SALGADO', '91.png', '1. Bata os ingredientes da massa no liquidificador e reserve;
2. Misture todos os ingredientes do recheio;
3. Unte uma forma, coloque a massa e por cima coloque o recheio;
4. Leve para assar até dourar.'),
(88, 'Torta rápida - massa', 'SALGADO', '92.png', '1. Bata todos os ingredientes no liquidificador e coloque em uma forma untada com óleo;
2. Espalhe o recheio em cima da massa, polvilhe com queijo ralado, e leve ao forno pré-aquecido por aproximadamente 45 minutos.'),
(89, 'Torta 3 pingos - massa', 'SALGADO', '93.png', '1. Bata todos os ingredientes no liquidificador e coloque em uma forma untada com óleo;
2. Espalhe o recheio em cima da massa e cubra com o restante da massa de torta;
3. Leve para assar'),
(90, 'Torta de liquidificador - massa', 'SALGADO', '94.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Pegue uma assadeira e unte com óleo ou margarina;
3. Coloque a massa na assadeira e recheie como desejar;
4. Leve para assar.'),
(91, 'Pãezinhos de carne - recheio', 'SALGADO', NULL, '1. Frite o óleo com a cebola e a carne de porco (ou outra carne) moída;
2. Deixe refogar em fogo baixo;
3. Misture a farinha de trigo de modo que envolva toda a carne e acrescente o molho de carne (caldo de carne) que dissolveu em meia xícara (chá) de água quente;
4. Despeje essa mistura sobre a carne refogada, mexendo sempre até engrossar;
5. Tempere com a pimenta do reino e apague o fogo;
6. Misture as azeitonas e deixe esfriar.'),
(92, 'Dobradinha', 'SALGADO', NULL, '1. Tempere muito bem o bucho e cozinhe em uma panela de pressão;
2. Enquanto isso, dê uma fervida na batata, cenoura e linguiça calabresa, e tempere com cheiro verde;
3. Depois de cozido o bucho, misture todos os ingredientes na panela e sirva.'),
(93, 'Farofa com miúdos de frango', 'SALGADO', NULL, '1. Em uma panela, coloque óleo, alho e cebola e deixe fritar;
2. Adicione, então, os miúdos de frango picadinhos e deixe dar uma refogada;
3. Coloque um pouco de água quente e feche na pressão até que os miúdos fiquem bem macios;
4. Acrescente azeitonas picadas, ovos cozidos picados, cheiro verde, sal, pimenta do reino e uma colher de margarina;
5. Vá despejando aos poucos a farinha de milho e mexendo até que fique uma farofa úmida.'),
(94, 'Cuscuz integral', 'SALGADO', NULL, '1. Escolha e lave o trigo. Leve para cozinhar por 40 minutos e reserve;
2. Doure a cebola e o alho no azeite;
3. Acrescente a casca de chuchu, o tomate e o trigo cozido;
4. Junte a água e deixe ferver;
5. Tempere com sal a gosto;
6. Acrescente a salsa e, aos poucos, vá adicionando a farinha de trigo até engrossar;
7. Coloque em uma forma, deixe esfriar e desenforme.'),
(95, 'Salada tropicália', 'SALGADO', NULL, '1. Misture as maçãs com o suco de limão;
2. Acrescente os demais ingredientes mexendo com cuidado;
3. Decore a salada como desejar e sirva.'),
(96, 'Pão macio', 'SALGADO', NULL, '1. Em uma tigela, dissolva o fermento no açúcar, acrescente os ingredientes líquidos, os ovos e misture muito bem;
2. Acrescente aos poucos a farinha até formar uma massa macia e sove bem a massa;
3. Deixe a massa descansar por aproximadamente 1 hora;
4. Divida a massa e enrole como desejar;
5. Deixe descansar a massa e leve para assar.'),
(97, 'Pão de minuto', 'SALGADO', NULL, '1. Bata tudo no liquidificador por alguns minutos;
2. Coloque em uma vasilha grande e acrescente aos poucos a farinha de trigo peneirada, até desgrudar da mão;
3. Deixe crescer por 30 minutos;
4. Enrole e leve ao forno preaquecido.'),
(98, 'Pãozinho', 'SALGADO', NULL, '1. Ponha farinha até dar o ponto de enrolar;
2. Sovar bem e depois por no forno bem quente.'),
(99, 'Pãozinho de queijo', 'SALGADO', NULL, '1. Bata todos os ingredientes no liquidificador;
2. Separe a massa em bolinhas e coloque em uma assadeira untada com óleo;
3. Leve para assar.'),
(100, 'Pãezinhos de carne - massa', 'SALGADO', NULL, '1. Em uma tigela grande (ou bacia), misture a farinha, a manteiga e os ovos, misture bem com a ponta dos dedos;
2. Dissolva o fermento em 3 colheres (sopa) de água morna, adicione os temperos que preferir e junte à tigela de farinha;
3. Amasse a massa delicadamente até obter uma mistura homogênea;
4. Deixe a massa coberta para crescer por aproximadamente 35 minutos em local aquecido.')
ON CONFLICT (id) DO UPDATE SET nome=EXCLUDED.nome, categoria=EXCLUDED.categoria, imagem=EXCLUDED.imagem, modo_preparo=EXCLUDED.modo_preparo;

INSERT INTO receitas (id, nome, categoria, imagem, modo_preparo) VALUES
(101, 'Pãezinhos de carne - montagem', 'SALGADO', '105.png', '1. Abra a massa em porções e adicione o recheio;
2. Modele os pãezinhos;
3. Unte uma assadeira e coloque os pães;
4. Cubra-os e deixe crescer por 20 minutos;
5. Pincele os pães com gema de ovo e leve ao forno a 200°C por cerca de 35 minutos.'),
(102, 'Esfirra', 'SALGADO', '106.png', '1. Coloque em uma tigela o fermento (dissolvido no leite morno), o sal, açúcar e 2 xícaras de farinha de trigo, misture e deixe dobrar de volume;
2. Logo, acrescente o ovo, o óleo e o restante da farinha, até a massa se desprender da mão, deixando-a macia;
3. Sove um pouco;
4. Divida a massa em bolinhas do mesmo tamanho, abra uma a uma, recheie e modele;
5. Coloque as esfirras em uma assadeira, pincele com gema de ovo;
6. Deixe crescer e leve para assar.'),
(103, 'Bauru de forno', 'SALGADO', '107.png', '1. Bata tudo no liquidificador e coloque em uma assadeira untada com a metade da massa. Colocar uma camada de queijo e presunto, e outra de tomate picadinho temperado com sal, pimenta, cebola e azeitona. Cubra com a outra metade da massa. Leve ao forno.'),
(104, 'Bolinho de batata', 'SALGADO', '108.png', '1. Colocar todos os ingredientes numa vasilha, amassar bem, deixar a massa meia hora na geladeira, depois fazer bolinha e fritar em óleo quente.'),
(105, 'Panqueca', 'SALGADO', '109.png', '1. Bata todos os ingredientes no liquidificador até ficar uma mistura homogênea;
2. Pegue uma frigideira e unte com óleo ou margarina;
3. Coloque a massa na assadeira e espere até a massa soltar do fundo, vire e deixe fritar do outro lado;
4. Acrescente o recheio e enrole.'),
(106, 'Canudo', 'SALGADO', '110.png', '1. Em um recipiente coloque a farinha, o sal e o óleo;
2. Misture com as mãos. Acrescente a água morna aos poucos até dar ponto. A seguir sove sobre superfície lisa. Deixe descansar por aproximadamente 15 minutos. Abra a massa com o rolo (bem fina). Corte-a em tiras compridas e enrole-as como canudo formando um cone. Frite em uma panela com óleo bem quente, retire da panela e escorra. Após escorrer, recheie a gosto.'),
(107, 'Risole', 'SALGADO', '111.png', '1. Misture todos os ingredientes e deixe cozinhar até dar o ponto;
2. Em uma mesa abra a massa e corte com um copo;
3. Recheie como desejar;
4. Feche a massa e passe nos ovos e na farinha para fritar.'),
(108, 'Coxinha', 'SALGADO', '112.png', '1. Pegue uma panela e coloque a manteiga e a água;
2. Em seguida, coloque o tempero;
3. Coloque 1 kg de farinha de trigo na panela e comece a mexer;
4. Coloque óleo até a massa desgrudar da panela;
5. Espere esfriar e misture a massa com 1 kg de batata cozida e amassada;
6. Faça o recheio da sua preferência e enrole na massa.'),
(109, 'Nhoque Dona Maria', 'SALGADO', '113.png', '1. Cozinhe a batata e amasse;
2. Adicione na panela os outros ingredientes e misture;
3. Espere esfriar e faça bolinhas ou quadradinhos.'),
(110, 'Nhoque de forno da Nice', 'SALGADO', '114.png', '1. Cozinhe a batata e amasse;
2. Adicione na panela os outros ingredientes e misture;
3. Espere esfriar e faça bolinhas ou quadradinhos.'),
(111, 'Espaguete com abobrinha', 'SALGADO', 'Receitas/115.png', '1. Frite o toucinho no óleo;
2. Junte a abobrinha em rodelas e refogue ligeiramente;
3. Reserve a abobrinha em rodelas;
4. Na mesma panela, cozinhe os tomates, a abobrinha picadinha e o caldo Knorr dissolvido em 1 ½ xícara (chá) de água fervida por 10 minutos;
5. Misture o espaguete escorrido com a abobrinha reservada;
6. Polvilhe com queijo e sirva quente.'),
(112, 'Berinjela à parmegiana', 'SALGADO', 'Receitas/116.png', '1. Lave a berinjela e corte em tiras;
2. Pincele as berinjelas com óleo, tempere do jeito que desejar e passe na farinha;
3. Frite as berinjelas e coloque-as em uma assadeira;
4. Adicione queijo mussarela e cubra com o molho de tomate;
5. Leve a parmegiana ao forno e sirva.'),
(113, 'Massa para pastel', 'SALGADO', 'Receitas/117.png', '1. Coloque a farinha misturada com o sal em uma vasilha ou uma mesa e abra um buraco no meio;
2. Nesse buraco, coloque o óleo, a aguardente e um pouco de água;
3. Misture a água e a farinha aos poucos, cada vez pegando um pouco mais de farinha da borda do buraco;
4. Quando a massa estiver ficando dura, coloque mais água (a massa deve ficar macia);
5. Em uma superfície enfarinhada, abra a massa com o auxílio de um rolo, de forma que ela fique bem fina;
6. Recheie a gosto.'),
(114, 'Arroz com ervilha', 'SALGADO', 'Receitas/118.png', '1. Refogue a ervilha no óleo com a cebola e os tomates;
2. Retire o refogado de ervilha para um prato e reserve;
3. Na mesma panela, cozinhe o arroz com os temperos. Quando começar a secar, junte a ervilha, misture e termine o cozimento.'),
(115, 'Patê de cenoura', 'SALGADO', 'Receitas/119.png', '1. Bata todos os ingredientes no liquidificador;
2. Em seguida, leve ao fogo a mistura até engrossar;
3. Coloque 2 latas de extrato de tomate no liquidificador e misture com o patê.'),
(116, 'Recheio de abacaxi', 'DOCE', 'Receitas/121.png', '1. Lave o abacaxi, descasque e coloque para cozinhar com 1 litro de água e 2 copos de açúcar;
2. Ferva por 20 minutos;
3. Depois, coe e reserve o suco;
4. Pique o abacaxi em pedacinhos;
5. Volte o suco para a panela e complete com água até dar 1 litro novamente;
6. Coloque 4 colheres de maisena e adicione o açúcar;
7. Leve ao fogo para engrossar;
8. Depois do creme pronto, coloque 1 lata de creme de leite com o soro.'),
(117, 'Recheio de mousse', 'DOCE', 'Receitas/122.png', '1. Coloque o leite na panela e dissolva a maisena, para não ficar com bolas;
2. Coloque o leite moça aos poucos e misture;
3. Cozinhe em fogo baixo até que possua uma consistência mais firme.'),
(118, 'Molho de pimenta', 'MOLHO', 'Receitas/124.png', '1. Bata todos os ingredientes no liquidificador e coloque em um pote para armazenar na geladeira.'),
(119, 'Tempero', 'MOLHO', 'Receitas/125.png', '1. Bata todos os ingredientes no liquidificador (menos o sal) e coloque em um pote para armazenar na geladeira.'),
(120, 'Molho para churrasco', 'MOLHO', 'Receitas/126.png', '1. Bata todos os ingredientes no liquidificador e coloque em um pote para armazenar na geladeira ou servir.')
ON CONFLICT (id) DO UPDATE SET nome=EXCLUDED.nome, categoria=EXCLUDED.categoria, imagem=EXCLUDED.imagem, modo_preparo=EXCLUDED.modo_preparo;

-- ingredientes: 127 linhas
INSERT INTO ingredientes (id, nome) VALUES
(1, 'Abacaxi'),
(2, 'Abobrinha'),
(3, 'Achocolatado (Nescau)'),
(4, 'Açúcar'),
(5, 'Agrião'),
(6, 'Água'),
(7, 'Aguardente (pinga)'),
(8, 'Alho'),
(9, 'Ameixa'),
(10, 'Amêndoas'),
(11, 'Amendoim'),
(12, 'Amido de milho (maisena)'),
(13, 'Arroz'),
(14, 'Azeite'),
(15, 'Azeitona'),
(16, 'Banana'),
(17, 'Banha'),
(18, 'Batata'),
(19, 'Baunilha'),
(20, 'Berinjela'),
(21, 'Bicarbonato de sódio'),
(22, 'Bolo pronto'),
(23, 'Café'),
(24, 'Caldo de carne'),
(25, 'Caldo de carne ou tempero (alternativas)'),
(26, 'Canela'),
(27, 'Canjica'),
(28, 'Carne de porco'),
(29, 'Carne moída'),
(30, 'Cebola'),
(31, 'Cebolinha'),
(32, 'Cenoura'),
(33, 'Cereja'),
(34, 'Cheiro-verde'),
(35, 'Chocolate ao leite'),
(36, 'Chocolate branco (Laka)'),
(37, 'Chocolate em pó'),
(38, 'Chocolate granulado'),
(39, 'Chocolate meio amargo'),
(40, 'Chuchu'),
(41, 'Coco'),
(42, 'Conhaque'),
(43, 'Cravo-da-índia'),
(44, 'Creme de leite'),
(45, 'Emulsificante'),
(46, 'Erva-doce'),
(47, 'Ervilha'),
(48, 'Espaguete'),
(49, 'Extrato de tomate'),
(50, 'Farinha de milho'),
(51, 'Farinha de trigo'),
(52, 'Fécula de batata'),
(53, 'Fermento (tipo não especificado)'),
(54, 'Fermento biológico'),
(55, 'Fermento químico'),
(56, 'Frango'),
(57, 'Frutas cristalizadas'),
(58, 'Fubá'),
(59, 'Gelatina (sabor/tipo não especificado)'),
(60, 'Gelatina em folhas'),
(61, 'Gelatina sabor abacaxi'),
(62, 'Gelatina sabor morango'),
(63, 'Geleia'),
(64, 'Goiabada'),
(65, 'Gordura'),
(66, 'Gordura vegetal'),
(67, 'Iogurte natural'),
(68, 'Iogurte sabor morango (Danone)'),
(69, 'Ketchup'),
(70, 'Laranja'),
(71, 'Laranja cristalizada'),
(72, 'Leite'),
(73, 'Leite condensado'),
(74, 'Leite de coco'),
(75, 'Leite em pó'),
(76, 'Liga neutra'),
(77, 'Limão'),
(78, 'Linguiça'),
(79, 'Louro'),
(80, 'Maçã'),
(81, 'Maionese'),
(82, 'Mandioca'),
(83, 'Manteiga'),
(84, 'Manteiga e água (item ambíguo)'),
(85, 'Maracujá'),
(86, 'Margarina'),
(87, 'Maria-mole'),
(88, 'Massa de tomate'),
(89, 'Milho'),
(90, 'Miúdos de frango'),
(91, 'Molho de pimenta'),
(92, 'Molho de tomate'),
(93, 'Molho de tomate (Pomarola)'),
(94, 'Morango'),
(95, 'Muçarela'),
(96, 'Nata'),
(97, 'Noz-moscada'),
(98, 'Nozes'),
(99, 'Óleo'),
(100, 'Óleo ou manteiga (alternativas)')
ON CONFLICT (id) DO UPDATE SET nome=EXCLUDED.nome;

INSERT INTO ingredientes (id, nome) VALUES
(101, 'Ovos'),
(102, 'Palmito'),
(103, 'Palmix'),
(104, 'Pão'),
(105, 'Pêssego'),
(106, 'Pimenta'),
(107, 'Pimenta malagueta'),
(108, 'Pimenta-do-reino'),
(109, 'Pimentão'),
(110, 'Polvilho doce'),
(111, 'Presunto'),
(112, 'Purê de tomate'),
(113, 'Queijo'),
(114, 'Queijo parmesão'),
(115, 'Repolho'),
(116, 'Requeijão'),
(117, 'Rum'),
(118, 'Sal'),
(119, 'Sal amoníaco'),
(120, 'Salsa / salsinha'),
(121, 'Suco de laranja'),
(122, 'Tempero não especificado'),
(123, 'Tomate'),
(124, 'Toucinho'),
(125, 'Trigo em grão'),
(126, 'Uvas-passas'),
(127, 'Vinagre')
ON CONFLICT (id) DO UPDATE SET nome=EXCLUDED.nome;

-- receita_ingredientes: 806 linhas
INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(1, 1, 101, '4 gemas', TRUE),
(2, 1, 4, '2 xícaras (chá) de açúcar', TRUE),
(3, 1, 86, '3 colheres (sopa) de margarina', TRUE),
(4, 1, 72, '1 xícara (chá) de leite', TRUE),
(5, 1, 51, '2 xícaras (chá) de farinha de trigo', TRUE),
(6, 1, 12, '½ xícara (chá) de maisena', TRUE),
(7, 1, 55, '1 colher (sopa) de fermento em pó', TRUE),
(8, 1, 101, '4 claras em neve', TRUE),
(9, 1, 38, '1 xícara (chá) de chocolate granulado', TRUE),
(10, 1, 41, '1 xícara (chá) de coco ralado', FALSE),
(11, 2, 89, '6 espigas de milho', TRUE),
(12, 2, 73, '1 lata de leite condensado', TRUE),
(13, 2, 83, '4 colheres de manteiga', TRUE),
(14, 2, 101, '4 ovos', TRUE),
(15, 2, 4, '3 colheres de açúcar', TRUE),
(16, 2, 53, '1 colher de fermento', TRUE),
(17, 3, 89, '1 lata de milho com água', TRUE),
(18, 3, 101, '3 ovos', TRUE),
(19, 3, 99, '1 xícara de óleo', TRUE),
(20, 3, 4, '2 xícaras de açúcar', TRUE),
(21, 3, 58, '1 colher de fubá', TRUE),
(22, 3, 53, '1 colher de fermento', TRUE),
(23, 4, 4, '1 copo de açúcar', TRUE),
(24, 4, 51, '1 copo de farinha', TRUE),
(25, 4, 58, '1 copo de fubá', TRUE),
(26, 4, 72, '1 copo de leite', TRUE),
(27, 4, 99, '½ copo de óleo', TRUE),
(28, 4, 101, '3 ovos', TRUE),
(29, 4, 53, '1 colher de fermento', TRUE),
(30, 4, 113, 'Queijo ralado a gosto', FALSE),
(31, 5, 101, '4 ovos', TRUE),
(32, 5, 6, '1 copo de água', TRUE),
(33, 5, 99, '½ copo de óleo', TRUE),
(34, 5, 51, '3 copos de farinha de trigo', TRUE),
(35, 5, 4, '2 copos de açúcar', TRUE),
(36, 5, 53, '1 colher de fermento', TRUE),
(37, 6, 101, '2 ovos', TRUE),
(38, 6, 72, '2 xícaras de leite', TRUE),
(39, 6, 4, '1 ½ xícaras de açúcar', TRUE),
(40, 6, 58, '2 xícaras de fubá', TRUE),
(41, 6, 51, '2 xícaras de farinha', TRUE),
(42, 6, 53, '1 colher de fermento', TRUE),
(43, 7, 101, '5 a 6 ovos', TRUE),
(44, 7, 121, '1 xícara de suco de laranja', TRUE),
(45, 7, 4, '2 xícaras de açúcar', TRUE),
(46, 7, 51, '3 xícaras de farinha', TRUE),
(47, 7, 86, '2 colheres de margarina', TRUE),
(48, 7, 53, '1 colher de fermento', TRUE),
(49, 8, 101, '4 ovos', TRUE),
(50, 8, 51, '2 copos e meio de farinha', TRUE),
(51, 8, 6, '1 copo de água morna', TRUE),
(52, 8, 4, '2 copos e meio de açúcar', TRUE),
(53, 8, 53, 'Fermento (quantidade não informada) [citado apenas no preparo]', TRUE),
(54, 9, 22, 'Bolo já pronto', TRUE),
(55, 9, 73, '1 lata de leite condensado', TRUE),
(56, 9, 44, '1 lata de creme de leite', TRUE),
(57, 9, 72, '1 litro de leite', TRUE),
(58, 9, 12, '4 colheres de maisena', TRUE),
(59, 9, 105, '1 lata de pêssego', FALSE),
(60, 9, 41, '1 pacote de coco ralado', FALSE),
(61, 10, 86, '250 gramas de margarina', TRUE),
(62, 10, 4, '3 copos de açúcar', TRUE),
(63, 10, 51, '2 copos de farinha de trigo', TRUE),
(64, 10, 52, '1 pacote de fécula de batata', TRUE),
(65, 10, 72, '1 vidro de leite', TRUE),
(66, 10, 55, '1 colher de sopa de fermento em pó', TRUE),
(67, 11, 82, '1 pires de mandioca ralada', TRUE),
(68, 11, 4, '1 pires de açúcar', TRUE),
(69, 11, 101, '3 ovos', TRUE),
(70, 11, 55, '1 colher de fermento em pó', TRUE),
(71, 11, 113, '1 pires de queijo', FALSE),
(72, 12, 86, '1/2 xícara de margarina (100 g)', TRUE),
(73, 12, 4, '1/2 xícara (chá) de açúcar', TRUE),
(74, 12, 101, '2 ovos', TRUE),
(75, 12, 51, '2 xícaras (chá) de farinha de trigo', TRUE),
(76, 12, 55, '2 colheres (chá) de fermento em pó', TRUE),
(77, 12, 16, '1 xícara (chá) de banana nanica amassada', TRUE),
(78, 12, 19, '1 colher (chá) de essência de baunilha', FALSE),
(79, 13, 101, '5 ovos', TRUE),
(80, 13, 4, '2 1/2 xícaras de açúcar refinado', TRUE),
(81, 13, 6, '1 copo de água quente', TRUE),
(82, 13, 51, '2 1/2 xícaras de farinha', TRUE),
(83, 13, 53, '1 colher de sopa de fermento', TRUE),
(84, 14, 101, '4 ovos', TRUE),
(85, 14, 83, '1 colher de manteiga', TRUE),
(86, 14, 4, '3 xícaras de açúcar refinado', TRUE),
(87, 14, 58, '1 xícara de fubá', TRUE),
(88, 14, 51, '2 colheres de farinha de trigo', TRUE),
(89, 14, 72, '4 xícaras de leite', TRUE),
(90, 14, 53, '1 colher de fermento', TRUE),
(91, 14, 41, '1 pacote de coco', FALSE),
(92, 14, 113, '1 pacote de queijo', FALSE),
(93, 15, 32, '1 cenoura grande', TRUE),
(94, 15, 4, '2 xícaras de açúcar refinado', TRUE),
(95, 15, 99, '1 xícara de óleo', TRUE),
(96, 15, 51, '3 xícaras de farinha', TRUE),
(97, 15, 101, '3 ovos', TRUE),
(98, 15, 53, '1 colher de fermento', TRUE),
(99, 15, 4, '8 colheres de açúcar', FALSE),
(100, 15, 83, '1 colher de manteiga', FALSE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;

INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(101, 15, 3, '3 colheres de Nescau', FALSE),
(102, 15, 72, '4 colheres de leite', FALSE),
(103, 16, 70, '1 laranja sem sementes cortada em quadrados', TRUE),
(104, 16, 99, '1/2 xícara de óleo', TRUE),
(105, 16, 101, '3 ovos', TRUE),
(106, 16, 51, '2 xícaras de farinha de trigo', TRUE),
(107, 16, 53, '1 colher de sopa de fermento', TRUE),
(108, 16, 70, '2 laranjas espremidas', FALSE),
(109, 16, 4, '1 xícara de açúcar', FALSE),
(110, 17, 4, '1 1/2 xícaras (chá) de açúcar', TRUE),
(111, 17, 86, '3 colheres (sopa) de margarina', TRUE),
(112, 17, 101, '4 ovos', TRUE),
(113, 17, 82, '2 xícaras (chá) de mandioca crua descascada e ralada', TRUE),
(114, 17, 55, '1 colher (sopa) de fermento em pó', TRUE),
(115, 17, 64, '1 1/2 xícaras de chá de goiabada picada em pedaços pequenos', TRUE),
(116, 17, 41, '1 pacote de coco ralado', FALSE),
(117, 17, 118, '1/2 colher (café) de sal', FALSE),
(118, 18, 101, '6 ovos (claras separadas)', TRUE),
(119, 18, 4, '1/2 kg de açúcar refinado', TRUE),
(120, 18, 51, '1/2 kg de farinha de trigo', TRUE),
(121, 18, 83, '200 g de manteiga', TRUE),
(122, 18, 74, '1 vidro de leite de coco', TRUE),
(123, 18, 72, '1 vidro de leite', TRUE),
(124, 18, 53, '1 1/2 colher de fermento', TRUE),
(125, 18, 4, '2 copos de açúcar', TRUE),
(126, 18, 41, '1 pacote de coco ralado', TRUE),
(127, 19, 72, '2 copos de leite', TRUE),
(128, 19, 99, '1/2 copo de óleo', TRUE),
(129, 19, 101, '3 ovos', TRUE),
(130, 19, 50, '2 copos de farinha de milho', TRUE),
(131, 19, 53, '1 colher de fermento', TRUE),
(132, 19, 4, '1 1/2 copos de açúcar refinado', TRUE),
(133, 19, 41, '1 pacote de coco ralado', FALSE),
(134, 19, 113, '1 pacote de queijo ralado', FALSE),
(135, 20, 101, '4 ovos', TRUE),
(136, 20, 86, '1/2 xícara (chá) de margarina', TRUE),
(137, 20, 4, '2 xícaras (chá) de açúcar', TRUE),
(138, 20, 82, '4 xícaras (chá) de mandioca ralada', TRUE),
(139, 20, 85, '1 xícara (chá) de suco de maracujá', TRUE),
(140, 20, 55, '2 1/2 colheres (sopa) de fermento em pó', TRUE),
(141, 20, 118, 'Sal a gosto', FALSE),
(142, 21, 3, '1 xícara (chá) de Nescau', TRUE),
(143, 21, 72, '1 litro de leite', TRUE),
(144, 21, 73, '1 lata de leite condensado', TRUE),
(145, 21, 12, '1 xícara (chá) de maisena', TRUE),
(146, 21, 44, '1 lata de creme de leite', TRUE),
(147, 21, 4, '1 ½ xícaras de açúcar', FALSE),
(148, 22, 51, '3 xícaras de farinha de trigo', TRUE),
(149, 22, 4, '3 xícaras de açúcar', TRUE),
(150, 22, 83, '2 colheres de manteiga', TRUE),
(151, 22, 101, '2 ovos', TRUE),
(152, 22, 53, '2 colheres de fermento', TRUE),
(153, 22, 72, 'Leite, somente se a massa precisar (quantidade não informada) [citado apenas no preparo]', FALSE),
(154, 23, 73, '1 lata de leite condensado', TRUE),
(155, 23, 72, '2 latas de leite', TRUE),
(156, 23, 101, '3 gemas', TRUE),
(157, 23, 12, '3 colheres de Maizena', TRUE),
(158, 23, 44, '1 lata de creme de leite', TRUE),
(159, 23, 80, 'Maçãs em fatias (quantidade não informada)', TRUE),
(160, 23, 4, '3 colheres de açúcar', FALSE),
(161, 23, 19, '3 gotas de baunilha', FALSE),
(162, 24, 51, '1 xícara (chá) de farinha de trigo', TRUE),
(163, 24, 4, '2 colheres (sopa) de açúcar', TRUE),
(164, 24, 83, '4 colheres (sopa) de manteiga', TRUE),
(165, 24, 101, '1 gema', TRUE),
(166, 24, 10, '4 colheres (sopa) de amêndoas torradas e moídas', FALSE),
(167, 25, 72, '½ litro de leite', TRUE),
(168, 25, 101, '3 gemas', TRUE),
(169, 25, 4, '4 colheres (sopa) de açúcar', TRUE),
(170, 25, 60, '4 folhas de gelatina branca', TRUE),
(171, 25, 39, '1 tablete de chocolate meio amargo Lacta picado fino (200 g)', TRUE),
(172, 25, 36, '1 tablete de chocolate Laka picado (200 g)', TRUE),
(173, 25, 19, '1 fava de baunilha ou algumas gotas de essência de baunilha', FALSE),
(174, 26, 41, '1 coco ralado', TRUE),
(175, 26, 4, '4 xícaras (chá) de açúcar', TRUE),
(176, 26, 101, '3 ovos', TRUE),
(177, 26, 35, '1 embalagem de cobertura de chocolate ao leite (500 g)', TRUE),
(178, 27, 75, '1 lata de leite ninho', TRUE),
(179, 27, 3, '1 lata de nescau', TRUE),
(180, 27, 73, '2 latas de leite condensado', TRUE),
(181, 27, 83, '1 colher de manteiga', TRUE),
(182, 27, 4, 'Um pouco de açúcar (quantidade não informada)', FALSE),
(183, 28, 4, '1 xícara de açúcar', TRUE),
(184, 28, 113, '1 ½ xícaras de queijo ralado', TRUE),
(185, 28, 101, '6 ovos', TRUE),
(186, 28, 4, 'Açúcar de confeiteiro para enfeitar (acabamento)', FALSE),
(187, 28, 41, 'Coco para finalizar (quantidade não informada) [citado apenas no preparo]', FALSE),
(188, 29, 59, '½ caixa de gelatina', TRUE),
(189, 29, 6, '¼ xícara (chá) de água', TRUE),
(190, 29, 72, '2 xícaras (chá) de leite', TRUE),
(191, 29, 67, '1 copo de iogurte natural', TRUE),
(192, 29, 4, '4 colheres (chá) de açúcar', FALSE),
(193, 30, 72, '1 litro e meio de leite', TRUE),
(194, 30, 68, '1 copinho de Danone sabor morango', TRUE),
(195, 30, 73, '1 lata de leite condensado', TRUE),
(196, 30, 62, '1 caixa de gelatina sabor morango dissolvida em 1 copo de água fervente', TRUE),
(197, 31, 73, '1 lata de Leite Moça', TRUE),
(198, 31, 72, '2 vezes a medida de leite (usar a lata como medida)', TRUE),
(199, 31, 101, '3 ovos', TRUE),
(200, 31, 4, '1 xícara (chá) de açúcar', FALSE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;

INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(201, 31, 6, '½ xícara (chá) de água para a calda [citado apenas no preparo]', FALSE),
(202, 32, 75, '10 colheres de leite ninho', TRUE),
(203, 32, 6, '2 copos pequenos de água', TRUE),
(204, 32, 4, '2 xícaras de açúcar', TRUE),
(205, 32, 101, '3 ovos', TRUE),
(206, 33, 89, '7 espigas de milho verde', TRUE),
(207, 33, 74, '1 vidro de leite de coco', TRUE),
(208, 33, 101, '2 ovos', TRUE),
(209, 33, 86, '1 colher de margarina', TRUE),
(210, 33, 55, '1 colher de fermento em pó', TRUE),
(211, 33, 4, 'Açúcar a gosto', TRUE),
(212, 34, 73, '1 lata de leite condensado', TRUE),
(213, 34, 72, '1 lata de leite', TRUE),
(214, 34, 101, '4 ovos', TRUE),
(215, 34, 4, '½ xícara de açúcar (para a calda)', FALSE),
(216, 35, 75, '12 colheres de leite ninho', TRUE),
(217, 35, 4, '12 colheres de açúcar', TRUE),
(218, 35, 101, '3 ovos', TRUE),
(219, 35, 6, '1 copo de água', TRUE),
(220, 35, 41, '1 pacote de coco', FALSE),
(221, 36, 4, '30 colheres de açúcar', TRUE),
(222, 36, 51, '16 colheres de farinha de trigo', TRUE),
(223, 36, 101, '8 ovos', TRUE),
(224, 36, 72, '1 garrafa de leite', TRUE),
(225, 36, 41, '1 pacote de coco ralado', TRUE),
(226, 36, 113, '1 pacote de queijo ralado', FALSE),
(227, 37, 87, '1 caixa de maria mole', TRUE),
(228, 37, 6, '1 copo de água fervida', TRUE),
(229, 37, 101, '2 ovos', TRUE),
(230, 37, 73, '1 lata de leite condensado', TRUE),
(231, 37, 44, '1 lata de creme de leite', TRUE),
(232, 37, 72, '1 lata de leite de vaca', TRUE),
(233, 37, 74, '1 vidro de leite de coco', FALSE),
(234, 38, 101, '5 ovos', TRUE),
(235, 38, 51, '5 colheres de farinha de trigo', TRUE),
(236, 38, 4, '18 colheres de açúcar', TRUE),
(237, 38, 72, '2 copos de leite', TRUE),
(238, 38, 41, 'Coco a vontade', TRUE),
(239, 38, 113, '1 pacote de queijo', FALSE),
(240, 39, 4, '1 xícara (chá) de açúcar', TRUE),
(241, 39, 13, '½ xícara (chá) de arroz cru', TRUE),
(242, 39, 73, '1 lata de Leite Moça', TRUE),
(243, 39, 73, '1 e ½ medida de suco de laranja (usar a lata de leite condensado como medida)', TRUE),
(244, 39, 101, '3 ovos', TRUE),
(245, 39, 70, '1 pedaço de casca de laranja', FALSE),
(246, 39, 71, '½ xícara (chá) de laranja cristalizada picada', FALSE),
(247, 40, 72, '1 litro de leite', TRUE),
(248, 40, 101, '6 ovos', TRUE),
(249, 40, 4, '1 ½ xícara de açúcar refinado', TRUE),
(250, 40, 104, '2 pão francês', TRUE),
(251, 40, 4, '1 xícara de açúcar cristal para a calda', FALSE),
(252, 41, 51, '8 xícaras de farinha', TRUE),
(253, 41, 4, '3 colheres de açúcar refinada', TRUE),
(254, 41, 118, '1 colher de sal', TRUE),
(255, 41, 101, '4 gemas', TRUE),
(256, 41, 53, '2 tabletes de fermento', TRUE),
(257, 41, 72, '2 xícaras de leite', TRUE),
(258, 41, 41, 'Coco (para polvilhar; quantidade não indicada)', TRUE),
(259, 41, 72, '1 ½ copo de leite', FALSE),
(260, 41, 4, '3 xícaras de açúcar', FALSE),
(261, 41, 86, '100 gramas de margarina', FALSE),
(262, 41, 4, '2 xícaras de açúcar', FALSE),
(263, 42, 73, '1 lata de leite condensado', TRUE),
(264, 42, 44, '1 creme de leite', TRUE),
(265, 42, 72, '1 lata de leite', TRUE),
(266, 42, 87, '1 caixa de maria mole', TRUE),
(267, 42, 6, '1 xícara de água quente [citado apenas no preparo]', TRUE),
(268, 43, 82, '2 xícaras (chá) de mandioca', TRUE),
(269, 43, 75, '½ xícara (chá) de leite em pó', TRUE),
(270, 43, 6, '4 xícaras (chá) de água', TRUE),
(271, 43, 4, '1 xícara (chá) de açúcar', FALSE),
(272, 44, 44, '1 xícara (chá) de creme de leite', TRUE),
(273, 44, 35, '6 tijolinhos de cobertura de chocolate ao leite Lacta (300g), picados', TRUE),
(274, 44, 23, '4 xícaras (chá) de café forte', TRUE),
(275, 44, 42, '½ xícara de conhaque', FALSE),
(276, 45, 53, '2 colheres de fermento', TRUE),
(277, 45, 4, '2 colheres de açúcar', TRUE),
(278, 45, 72, '1 copo de leite', TRUE),
(279, 45, 101, '4 gemas de ovos', TRUE),
(280, 45, 99, '2 colheres de óleo', TRUE),
(281, 45, 51, '4 xícaras de farinha', TRUE),
(282, 45, 118, '1 pitada de sal', FALSE),
(283, 46, 72, '1 copo de leite morno', TRUE),
(284, 46, 53, '2 colheres de fermento', TRUE),
(285, 46, 86, '2 colheres de margarina', TRUE),
(286, 46, 101, '2 ovos inteiros', TRUE),
(287, 46, 4, '4 colheres de açúcar refinada', TRUE),
(288, 46, 18, '3 batatas cozidas e amassadas', TRUE),
(289, 46, 51, '1 kg de farinha de trigo', TRUE),
(290, 46, 118, '1 pitada de sal', FALSE),
(291, 46, 97, '1 pitada de noz-moscada', FALSE),
(292, 47, 101, '5 ovos', TRUE),
(293, 47, 4, '1 ½ xícaras de açúcar refinado', TRUE),
(294, 47, 51, '1 ½ xícaras de farinha de trigo', TRUE),
(295, 47, 53, '1 colher de fermento', TRUE),
(296, 48, 72, '1 copo e meio de leite morno', TRUE),
(297, 48, 53, '3 tabletes de fermento', TRUE),
(298, 48, 101, '3 ovos', TRUE),
(299, 48, 99, '1 xícara de óleo', TRUE),
(300, 48, 83, '1 colher de manteiga', TRUE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;

INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(301, 48, 4, '5 colheres de açúcar', TRUE),
(302, 48, 51, '1kg de farinha de trigo ou até dar o ponto', TRUE),
(303, 48, 118, '1 pitada de sal', FALSE),
(304, 48, 72, '1 copo de leite', FALSE),
(305, 48, 73, '1 lata de leite condensado', FALSE),
(306, 48, 41, '1 saco de coco ralado', FALSE),
(307, 49, 101, '8 gemas', TRUE),
(308, 49, 103, '500 gramas de palmix', TRUE),
(309, 49, 6, '1 copo grande de água morna', TRUE),
(310, 49, 51, 'farinha de trigo até dar ponto', TRUE),
(311, 49, 57, '500 gramas de frutas cristalizadas', TRUE),
(312, 49, 118, '½ colher (café) de sal', FALSE),
(313, 49, 126, '300 gramas de uvas passas', FALSE),
(314, 50, 4, '4 xícaras de açúcar', TRUE),
(315, 50, 101, '5 ovos', TRUE),
(316, 50, 51, '5 colheres de farinha de trigo', TRUE),
(317, 50, 41, '5 colheres de coco', TRUE),
(318, 50, 72, '2 copos de leite', TRUE),
(319, 50, 113, '5 colheres de queijo', FALSE),
(320, 51, 51, '1 xícara (chá) de farinha de trigo', TRUE),
(321, 51, 12, '1 xícara (chá) de maisena', TRUE),
(322, 51, 55, '1 pitada de fermento em pó', TRUE),
(323, 51, 4, '1/2 xícara (chá) de açúcar', TRUE),
(324, 51, 86, '1 xícara (chá) de margarina', TRUE),
(325, 51, 101, '2 gemas', TRUE),
(326, 51, 9, '100 g de ameixa preta picada', TRUE),
(327, 51, 19, '1 colher de essência de baunilha', FALSE),
(328, 52, 51, '2 xícaras (chá) de farinha de trigo', TRUE),
(329, 52, 12, '2 xícaras de maisena', TRUE),
(330, 52, 55, '3 colheres (chá) de fermento em pó', TRUE),
(331, 52, 70, '2 colheres (chá) de raspas de laranja', TRUE),
(332, 52, 86, '1 xícara (chá) de margarina', TRUE),
(333, 52, 4, '1 xícara (chá) de açúcar', TRUE),
(334, 52, 101, '1 ovo', TRUE),
(335, 52, 72, '6 colheres (sopa) de leite', TRUE),
(336, 52, 19, '1 colher (sopa) de essência de baunilha', FALSE),
(337, 52, 118, '1 pitada de sal', FALSE),
(338, 53, 101, '4 ovos', TRUE),
(339, 53, 53, '50 gramas de fermento', TRUE),
(340, 53, 4, '3 colheres de açúcar', TRUE),
(341, 53, 99, '1 colher de óleo', TRUE),
(342, 53, 72, '1 copo grande de leite morno', TRUE),
(343, 53, 51, 'Farinha até dar o ponto', TRUE),
(344, 53, 86, '2 colheres de margarina bem cheias', TRUE),
(345, 53, 41, '1 pacote de coco pequeno', TRUE),
(346, 53, 4, '2 colheres de açúcar', TRUE),
(347, 53, 118, '1 pitada de sal', FALSE),
(348, 54, 101, '3 ovos', TRUE),
(349, 54, 86, '1 colher de margarina', TRUE),
(350, 54, 72, '1 copo de leite', TRUE),
(351, 54, 53, '1 colher de fermento', TRUE),
(352, 54, 99, '1 1/2 xícaras de óleo', TRUE),
(353, 54, 51, 'Farinha até dar o ponto', TRUE),
(354, 54, 118, '1 pitada de sal', FALSE),
(355, 54, 6, '2 copos de água', FALSE),
(356, 54, 4, '1 copo de açúcar', FALSE),
(357, 54, 26, 'Canela (quantidade não informada)', FALSE),
(358, 55, 73, '1 lata de leite condensado', TRUE),
(359, 55, 44, '1 lata de creme de leite', TRUE),
(360, 55, 85, '1 lata de suco de maracujá', TRUE),
(361, 55, 6, '1 lata de água morna', TRUE),
(362, 55, 85, '1 caixa de gelatina de maracujá', TRUE),
(363, 56, 72, '1 litro de leite', TRUE),
(364, 56, 3, '1 xícara e meia de Nescau', TRUE),
(365, 56, 73, '1 lata de leite condensado', TRUE),
(366, 56, 12, '6 colheres de Maisena', TRUE),
(367, 56, 44, '1 lata de creme de leite', TRUE),
(368, 56, 4, '1 colher de açúcar', FALSE),
(369, 57, 86, '1 tablete de margarina (200 g)', TRUE),
(370, 57, 101, '3 ovos inteiros', TRUE),
(371, 57, 37, '1 1/2 xícaras de chocolate em pó', TRUE),
(372, 57, 4, '1 1/2 xícaras de açúcar peneirado', TRUE),
(373, 57, 117, '1 colher (sopa) de rum', FALSE),
(374, 58, 96, '2 xícaras de nata', TRUE),
(375, 58, 101, '2 ovos', TRUE),
(376, 58, 4, '2 xícaras de açúcar refinado', TRUE),
(377, 58, 86, '2 colheres de sopa de margarina', TRUE),
(378, 58, 53, '1 colher bem cheia de fermento', TRUE),
(379, 58, 12, 'Maisena até dar o ponto', TRUE),
(380, 58, 118, '1 pitada de sal', FALSE),
(381, 59, 66, '500 g de gordura vegetal', TRUE),
(382, 59, 4, '5 colheres (sopa) de açúcar', TRUE),
(383, 59, 55, '1 colher (sopa) de fermento em pó', TRUE),
(384, 59, 12, '2 xícaras (chá) de maisena', TRUE),
(385, 59, 51, '5 colheres de farinha de trigo', TRUE),
(386, 59, 64, 'Goiabada em pedaços (quantidade não informada)', TRUE),
(387, 59, 101, 'Gema para pincelar (quantidade não informada)', FALSE),
(388, 60, 51, '2 xícaras de farinha de trigo', TRUE),
(389, 60, 4, '1/2 xícara de açúcar', TRUE),
(390, 60, 53, '2 colheres (café) de fermento', TRUE),
(391, 60, 83, '4 colheres de manteiga', TRUE),
(392, 60, 101, '2 gemas', TRUE),
(393, 60, 63, 'Geleia, sabor e quantidade não informados [citado apenas no preparo]', TRUE),
(394, 61, 11, '1 pacote de amendoim torrado e moído', TRUE),
(395, 61, 4, '1 pacote de açúcar cristal', TRUE),
(396, 61, 72, '1 copo de leite', TRUE),
(397, 61, 83, '1 colher de manteiga', TRUE),
(398, 61, 118, '1 pitada de sal', FALSE),
(399, 62, 51, '1 quilo de farinha', TRUE),
(400, 62, 4, '3 xícaras de açúcar', TRUE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;

INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(401, 62, 101, '3 ovos', TRUE),
(402, 62, 99, '1 copo de óleo', TRUE),
(403, 62, 72, '1 copo de leite', TRUE),
(404, 62, 7, '1 copo de pinga', TRUE),
(405, 62, 86, '2 colheres de margarina', TRUE),
(406, 62, 119, '2 colheres de sal amoníaco', TRUE),
(407, 63, 12, '1 caixa de maisena grande', TRUE),
(408, 63, 86, '300 gramas de margarina', TRUE),
(409, 63, 55, '1 colher de fermento em pó', TRUE),
(410, 63, 4, '1 xícara e meia de açúcar', TRUE),
(411, 63, 73, '1 lata de leite condensado', TRUE),
(412, 63, 101, '4 ovos inteiros', TRUE),
(413, 63, 19, 'Baunilha (quantidade não informada; indicada como opcional)', FALSE),
(414, 64, 101, '3 ovos', TRUE),
(415, 64, 86, '2 colheres de margarina', TRUE),
(416, 64, 72, '1 copo de leite', TRUE),
(417, 64, 4, '1 copo e meio de açúcar', TRUE),
(418, 64, 119, '1 pitada de sal amoníaco', TRUE),
(419, 64, 51, 'Farinha de trigo (até dar o ponto de massa de enrolar)', TRUE),
(420, 64, 4, '3 copos de açúcar', FALSE),
(421, 64, 6, '3 copos de água (levar ao fogo para engrossar)', FALSE),
(422, 64, 41, 'Coco ralado a gosto', FALSE),
(423, 65, 73, '1 lata de leite condensado', TRUE),
(424, 65, 41, '1 pacote de coco seco ralado', TRUE),
(425, 65, 114, '2 colheres de sopa de queijo parmesão ralado', TRUE),
(426, 65, 101, '2 gemas', TRUE),
(427, 66, 72, '1 litro e meio de leite', TRUE),
(428, 66, 4, '1 xícara de açúcar', TRUE),
(429, 66, 76, '1 colher de sopa de liga neutra', TRUE),
(430, 66, 73, '1 lata de leite condensado', TRUE),
(431, 66, 45, '1 colher de sobremesa rasa de emulsificante e estabilizante neutro (a imagem usa essa expressão)', TRUE),
(432, 67, 72, '1 litro e meio de leite', TRUE),
(433, 67, 4, '1 xícara de açúcar', TRUE),
(434, 67, 76, '1 colher de sopa de liga neutra', TRUE),
(435, 67, 74, '1/2 de leite de coco [UNIDADE AUSENTE NA LISTA ORIGINAL]', TRUE),
(436, 67, 41, '4 colheres de coco ralado', FALSE),
(437, 68, 72, '1 litro e meio de leite', TRUE),
(438, 68, 4, '1 xícara de açúcar', TRUE),
(439, 68, 76, '1 colher de sopa de liga neutra', TRUE),
(440, 68, 33, '100 g de cereja', TRUE),
(441, 69, 72, '1 litro e meio de leite', TRUE),
(442, 69, 4, '1 xícara de açúcar', TRUE),
(443, 69, 76, '1 colher de sopa de liga neutra', TRUE),
(444, 69, 94, '200 g de morango lavado e batido', TRUE),
(445, 70, 27, '2 xícaras de canjica', TRUE),
(446, 70, 6, '1 1/2 copos de água', TRUE),
(447, 70, 11, '1 saquinho de amendoim', TRUE),
(448, 70, 72, '1/2 litro de leite', TRUE),
(449, 70, 4, 'Açúcar a gosto', FALSE),
(450, 70, 26, 'Canela em pó (quantidade não informada)', FALSE),
(451, 71, 30, '1 cebola média ralada', TRUE),
(452, 71, 83, '2 colheres (sopa) de manteiga', TRUE),
(453, 71, 13, '3 xícaras (chá) de arroz lavado e escorrido', TRUE),
(454, 71, 111, '2 xícaras (chá) de presunto picado em cubinhos', TRUE),
(455, 71, 25, '2 tabletes de caldo Knorr (ou o tempero desejado)', TRUE),
(456, 71, 6, '½ litro de água fervente', TRUE),
(457, 71, 114, '2 xícaras (chá) de queijo parmesão ralado', TRUE),
(458, 72, 72, '1 litro de leite', TRUE),
(459, 72, 74, '1 vidro de leite de coco', TRUE),
(460, 72, 12, '3 colheres de Maizena', TRUE),
(461, 72, 4, '1 xícara de açúcar', TRUE),
(462, 72, 41, '2 colheres (sopa) de coco ralado [citado apenas no preparo]', FALSE),
(463, 72, 73, 'Leite condensado (quantidade não informada) [citado apenas no preparo]', FALSE),
(464, 73, 101, '3 claras', TRUE),
(465, 73, 4, '9 colheres de açúcar refinado', TRUE),
(466, 73, 83, '250 g de manteiga sem sal', TRUE),
(467, 74, 101, '1 copo de clara', TRUE),
(468, 74, 4, '3 copos de açúcar refinado', TRUE),
(469, 75, 72, '1 litro de leite fervido', TRUE),
(470, 75, 4, '600 gramas de açúcar', TRUE),
(471, 75, 12, '1 colher de maisena', TRUE),
(472, 75, 55, '1 colher (café) de fermento em pó', FALSE),
(473, 76, 72, '1 ½ litro e meio de leite', TRUE),
(474, 76, 4, '1 kg de açúcar', TRUE),
(475, 76, 21, '1 colher de chá de bicarbonato de sódio', FALSE),
(476, 77, 11, '1 pacote de amendoim', TRUE),
(477, 77, 4, '4 xícaras de açúcar', TRUE),
(478, 77, 73, '1 lata de leite condensado', TRUE),
(479, 77, 83, '1 colher de manteiga', FALSE),
(480, 78, 1, '1 abacaxi picado', TRUE),
(481, 78, 6, '5 copos de água', TRUE),
(482, 78, 44, '1 lata de creme de leite sem o soro', TRUE),
(483, 78, 61, '1 caixa de gelatina sabor abacaxi', TRUE),
(484, 78, 6, '1 xícara de água fervente', TRUE),
(485, 78, 6, '1 xícara de água fria', TRUE),
(486, 78, 4, '4 colheres de açúcar', FALSE),
(487, 79, 51, '3 xícaras de farinha', TRUE),
(488, 79, 72, '1 ½ xícaras de leite', TRUE),
(489, 79, 101, '2 ovos', TRUE),
(490, 79, 99, '1 xícara de óleo', TRUE),
(491, 79, 86, '1 colher de margarina', TRUE),
(492, 79, 53, '1 colher de fermento', TRUE),
(493, 79, 118, '1 pitada de sal', FALSE),
(494, 80, 99, '1 xícara de óleo', TRUE),
(495, 80, 4, '1 colher de sopa de açúcar', TRUE),
(496, 80, 118, '1 pitada de sal', TRUE),
(497, 80, 53, '2 tabletes de fermento', TRUE),
(498, 80, 6, '2 copos de água morna', TRUE),
(499, 80, 51, 'Farinha até dar o ponto', TRUE),
(500, 80, 101, '1 ovo', FALSE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;

INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(501, 80, 86, '1 colher de margarina', FALSE),
(502, 81, 115, 'Repolho grande', TRUE),
(503, 81, 99, '1 colher (sopa) de óleo', TRUE),
(504, 81, 112, '1 ½ lata de purê de tomate', TRUE),
(505, 81, 24, '2 xícara (chá) de caldo de carne', TRUE),
(506, 81, 124, '1 ½ xícara de toucinho defumado picado', FALSE),
(507, 81, 118, 'Sal a gosto', FALSE),
(508, 81, 108, 'Pimenta-do-reino a gosto', FALSE),
(509, 82, 29, '250g de carne moída', TRUE),
(510, 82, 13, '1 xícara (chá) de arroz', TRUE),
(511, 82, 104, '½ xícara (chá) de pão amolecido no leite', TRUE),
(512, 82, 101, '1 ovo', TRUE),
(513, 82, 120, '1 colher (sopa) de salsa', FALSE),
(514, 82, 83, '1 colher (sopa) de manteiga', FALSE),
(515, 82, 118, 'Sal', FALSE),
(516, 82, 108, 'Pimenta do reino a gosto', FALSE),
(517, 82, 77, 'Suco de limão', FALSE),
(518, 83, 101, '3 ovos', TRUE),
(519, 83, 118, '1 colher pequena de sal', TRUE),
(520, 83, 51, '1 xícara de farinha', TRUE),
(521, 83, 72, '1 xícara de leite', TRUE),
(522, 83, 99, '1 xícara de óleo', TRUE),
(523, 83, 53, '2 colheres pequenas de fermento', TRUE),
(524, 83, 123, '3 tomates', TRUE),
(525, 83, 113, '1 saquinho de queijo ralado', FALSE),
(526, 83, 30, '2 cebolas', FALSE),
(527, 83, 47, '1 lata de ervilha', FALSE),
(528, 83, 15, '1 pacotinho de azeitona', FALSE),
(529, 84, 53, '50g de fermento', TRUE),
(530, 84, 51, 'Farinha até dar o ponto', TRUE),
(531, 84, 118, '1 pitada de sal', TRUE),
(532, 84, 101, '2 ovos', TRUE),
(533, 84, 72, '1 copo de leite', TRUE),
(534, 84, 29, '1kg de carne moída', TRUE),
(535, 85, 101, '2 gemas', TRUE),
(536, 85, 51, '2 xícaras de farinha de trigo', TRUE),
(537, 85, 12, '3 colheres de maisena', TRUE),
(538, 85, 53, '1 colher de fermento', TRUE),
(539, 85, 118, '1 colher de sal', TRUE),
(540, 85, 56, '1 pacote de peito de frango', TRUE),
(541, 85, 123, '4 tomates sem pele', TRUE),
(542, 85, 47, '1 lata de ervilha', FALSE),
(543, 85, 102, '1 lata de palmito', FALSE),
(544, 86, 72, '2 xícara (chá) de leite', TRUE),
(545, 86, 51, '½ xícara (chá) de farinha de trigo', TRUE),
(546, 86, 101, '2 ovos', TRUE),
(547, 86, 82, '3 xícaras (chá) de mandioca cozida', TRUE),
(548, 86, 99, '½ xícara (chá) de óleo', TRUE),
(549, 86, 55, '1 colher (sopa) de fermento em pó', TRUE),
(550, 86, 99, '2 colheres (sopa) de óleo', TRUE),
(551, 86, 5, '5 xícaras (chá) de talos de agrião', TRUE),
(552, 86, 118, 'Sal a gosto', FALSE),
(553, 86, 124, '2 colheres (sopa) de toucinho defumado', FALSE),
(554, 86, 30, '½ xícara (chá) de cebola', FALSE),
(555, 86, 8, '1 dente de alho', FALSE),
(556, 86, 120, '½ xícara (chá) de talos de salsa', FALSE),
(557, 86, 118, 'Sal a gosto', FALSE),
(558, 87, 51, '2 xícaras (chá) de farinha de trigo', TRUE),
(559, 87, 99, '1 xícara (chá) de óleo', TRUE),
(560, 87, 55, '1 colher (sopa) de fermento em pó', TRUE),
(561, 87, 101, '3 ovos', TRUE),
(562, 87, 47, '1 lata de ervilha', TRUE),
(563, 87, 93, '1 lata de pomarola', TRUE),
(564, 87, 113, '1 xícara (chá) de queijo ralado', FALSE),
(565, 87, 118, 'Sal a gosto [original: "sal agosto"]', FALSE),
(566, 87, 15, '100g de azeitonas verdes', FALSE),
(567, 87, 118, 'Sal a gosto', FALSE),
(568, 87, 91, 'Molho de pimenta a gosto', FALSE),
(569, 88, 55, '1 colher (sobremesa) de fermento químico em pó', TRUE),
(570, 88, 99, '1 xícara (chá) de óleo de soja', TRUE),
(571, 88, 51, '2 xícaras (chá) de farinha de trigo', TRUE),
(572, 88, 72, '2 xícaras (chá) de leite', TRUE),
(573, 88, 101, '3 ovos', TRUE),
(574, 88, 118, '1 pitada de sal', FALSE),
(575, 88, 113, 'Queijo ralado para polvilhar (quantidade não informada) [citado apenas no preparo]', FALSE),
(576, 89, 101, '3 ovos', TRUE),
(577, 89, 72, '2 xícaras de leite', TRUE),
(578, 89, 51, '1 xícara de farinha de trigo', TRUE),
(579, 89, 53, '1 colher (sopa) de fermento', TRUE),
(580, 89, 113, '1 pires de queijo', FALSE),
(581, 90, 101, '3 ovos', TRUE),
(582, 90, 51, '2 xícaras de farinha', TRUE),
(583, 90, 99, '1 xícara de óleo', TRUE),
(584, 90, 72, '2 xícaras de leite', TRUE),
(585, 90, 53, '1 colher de fermento', TRUE),
(586, 90, 113, '1 pires de queijo ralado', FALSE),
(587, 90, 118, '1 colher de café de sal', FALSE),
(588, 91, 99, '1 colher (sopa) de óleo', TRUE),
(589, 91, 28, '300 g de carne de porco moída (ou a carne que preferir)', TRUE),
(590, 91, 30, '1 cebola ralada', TRUE),
(591, 91, 51, '1 colher (sopa) de farinha de trigo', TRUE),
(592, 91, 24, '1 colher (sopa) de molho de carne (ou caldo de carne em pó)', TRUE),
(593, 91, 108, '1 colher (sopa) de pimenta do reino', FALSE),
(594, 91, 15, '½ xícara (chá) de azeitonas verdes picadas', FALSE),
(595, 92, 77, '1 quilo de bucho bem lavado e curtido com limão', TRUE),
(596, 92, 18, '1 quilo de batata', TRUE),
(597, 92, 32, '600 gramas de cenoura', TRUE),
(598, 92, 30, '1 cebola', TRUE),
(599, 92, 78, 'Linguiça calabresa', FALSE),
(600, 92, 34, 'Cheiro verde', FALSE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;

INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(601, 92, 106, 'Pimenta', FALSE),
(602, 93, 99, 'óleo', TRUE),
(603, 93, 90, 'miúdos de frango', TRUE),
(604, 93, 50, 'farinha de milho', TRUE),
(605, 93, 8, 'alho', FALSE),
(606, 93, 30, 'cebola', FALSE),
(607, 93, 34, 'cheiro verde', FALSE),
(608, 93, 15, 'azeitonas', FALSE),
(609, 93, 101, 'ovos cozidos', FALSE),
(610, 93, 108, 'pimenta do reino', FALSE),
(611, 93, 86, 'margarina', FALSE),
(612, 94, 125, '½ xícara de trigo em grão', TRUE),
(613, 94, 14, '4 colheres (sopa) de azeite', TRUE),
(614, 94, 40, '1 xícara (chá) de casca de chuchu cozida', TRUE),
(615, 94, 6, '2 xícaras (chá) de água', TRUE),
(616, 94, 51, '1 ½ xícara (chá) de farinha de trigo', TRUE),
(617, 94, 30, '½ xícara (chá) de cebola', FALSE),
(618, 94, 8, '2 dentes de alho', FALSE),
(619, 94, 123, '1 xícara (chá) de tomate', FALSE),
(620, 94, 118, 'Sal a gosto', FALSE),
(621, 94, 120, '3 colheres (sopa) de salsa', FALSE),
(622, 95, 80, '2 maçãs em cubinhos', TRUE),
(623, 95, 1, '2 xícaras (chá) de abacaxi fresco em cubinhos', TRUE),
(624, 95, 81, '1 xícara de maionese', TRUE),
(625, 95, 77, 'suco de meio limão', FALSE),
(626, 95, 41, '1 xícara (chá) de coco ralado', FALSE),
(627, 95, 98, '1 xícara (chá) de nozes picadas', FALSE),
(628, 95, 46, '1 xícara (chá) de erva doce picada', FALSE),
(629, 95, 126, '½ xícara (chá) de uvas passas', FALSE),
(630, 95, 105, '1 xícara de pêssego em cubos', FALSE),
(631, 96, 72, 'Meio litro de leite', TRUE),
(632, 96, 101, '3 ovos', TRUE),
(633, 96, 99, '1 copo de óleo', TRUE),
(634, 96, 4, '5 colheres de açúcar', TRUE),
(635, 96, 53, '60 gramas de fermento', TRUE),
(636, 96, 51, '1 kg de farinha', TRUE),
(637, 97, 51, '36 colheres de farinha de trigo', TRUE),
(638, 97, 4, '8 colheres de açúcar', TRUE),
(639, 97, 101, '4 ovos', TRUE),
(640, 97, 17, '4 colheres de banha', TRUE),
(641, 97, 83, '4 colheres de manteiga', TRUE),
(642, 97, 72, '1 copo de leite', TRUE),
(643, 97, 55, '2 colheres bem cheia de fermento em pó', TRUE),
(644, 98, 4, '3 xícaras de açúcar', TRUE),
(645, 98, 83, '3 colheres de manteiga', TRUE),
(646, 98, 17, '3 colheres de banha', TRUE),
(647, 98, 53, '1 colher de fermento', TRUE),
(648, 98, 101, '6 ovos', TRUE),
(649, 98, 72, '1 xícara de leite', TRUE),
(650, 98, 51, 'Farinha (até dar o ponto)', TRUE),
(651, 99, 110, '2 copos de polvilho doce', TRUE),
(652, 99, 99, '1 copo de óleo', TRUE),
(653, 99, 72, '1 copo de leite', TRUE),
(654, 99, 101, '1 ovo', TRUE),
(655, 99, 113, '1 copo de queijo ralado', TRUE),
(656, 99, 118, '1 pitada de sal', FALSE),
(657, 100, 51, '5 xícaras (chá) de farinha de trigo', TRUE),
(658, 100, 83, '1 pacote de manteiga em temperatura ambiente (200 g)', TRUE),
(659, 100, 101, '3 ovos', TRUE),
(660, 100, 54, '2 tabletes de fermento biológico para pão (30 g)', TRUE),
(661, 100, 122, 'Tempero a gosto', FALSE),
(662, 101, 101, 'Gema de ovo para pincelar (quantidade não informada) [citado apenas no preparo]', FALSE),
(663, 102, 51, '1 kg de farinha de trigo', TRUE),
(664, 102, 4, '4 colheres de açúcar', TRUE),
(665, 102, 53, '3 tabletes de fermento', TRUE),
(666, 102, 72, '2 copos de leite morno', TRUE),
(667, 102, 100, '5 colheres de óleo ou manteiga', TRUE),
(668, 102, 101, '1 ovo', TRUE),
(669, 102, 118, '1 pitada de sal', FALSE),
(670, 103, 72, '2 xícaras de leite', TRUE),
(671, 103, 99, '1 xícara de óleo', TRUE),
(672, 103, 51, '2 xícaras de farinha', TRUE),
(673, 103, 101, '3 ovos', TRUE),
(674, 103, 55, '1 colher de fermento em pó', TRUE),
(675, 103, 113, 'Queijo para o recheio (quantidade não informada) [citado apenas no preparo]', TRUE),
(676, 103, 111, 'Presunto para o recheio (quantidade não informada) [citado apenas no preparo]', TRUE),
(677, 103, 123, 'Tomate para o recheio (quantidade não informada) [citado apenas no preparo]', TRUE),
(678, 103, 113, '1 xícara de queijo ralado', FALSE),
(679, 103, 118, 'Sal a gosto', FALSE),
(680, 103, 106, 'Pimenta no recheio (quantidade não informada) [citado apenas no preparo]', FALSE),
(681, 103, 30, 'Cebola no recheio (quantidade não informada) [citado apenas no preparo]', FALSE),
(682, 103, 15, 'Azeitona no recheio (quantidade não informada) [citado apenas no preparo]', FALSE),
(683, 104, 18, 'Meio quilo de batata cozida e passada no espremedor', TRUE),
(684, 104, 101, '1 ovo', TRUE),
(685, 104, 12, '2 colheres de sopa de maizena', TRUE),
(686, 104, 99, 'Óleo para fritura (quantidade não informada) [citado apenas no preparo]', TRUE),
(687, 104, 113, '1 pires de queijo ralado', FALSE),
(688, 104, 118, 'Sal a gosto', FALSE),
(689, 104, 34, 'Cheiro-verde a gosto', FALSE),
(690, 104, 106, 'Pimenta a gosto', FALSE),
(691, 105, 51, '2 xícaras de farinha', TRUE),
(692, 105, 101, '2 ovos', TRUE),
(693, 105, 72, '1 copo de leite', TRUE),
(694, 105, 99, '½ colher de óleo', FALSE),
(695, 105, 118, '1 pitada de sal', FALSE),
(696, 106, 6, '1 xícara de água', TRUE),
(697, 106, 101, '2 gemas', TRUE),
(698, 106, 86, '1 ½ colheres de margarina', TRUE),
(699, 106, 65, '2 colheres (sopa) de gordura', TRUE),
(700, 106, 51, '600 g de farinha de trigo', TRUE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;

INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(701, 106, 99, 'Óleo para fritura (quantidade não informada) [citado apenas no preparo]', TRUE),
(702, 106, 118, 'Uma pitada de sal', FALSE),
(703, 107, 72, '4 copos de leite', TRUE),
(704, 107, 51, '4 copos de farinha bem cheios', TRUE),
(705, 107, 86, '3 colheres de sopa de margarina', TRUE),
(706, 107, 101, 'Ovos para empanar (quantidade não informada) [citado apenas no preparo]', TRUE),
(707, 107, 51, 'Farinha para empanar (quantidade não informada) [citado apenas no preparo]', TRUE),
(708, 107, 118, '1 pitada de sal', FALSE),
(709, 108, 84, '3 lata e meia de manteiga e água', TRUE),
(710, 108, 25, '1 caldo de kinor ou o tempero que desejar', TRUE),
(711, 108, 18, '1 kg de batata cozida e amassada', TRUE),
(712, 108, 99, 'Óleo', TRUE),
(713, 108, 51, '1 kg de farinha de trigo', TRUE),
(714, 109, 18, '1 kg de batata', TRUE),
(715, 109, 12, '2 xícaras de maisena', TRUE),
(716, 109, 101, '1 ovo', TRUE),
(717, 109, 86, '1 colher de margarina', TRUE),
(718, 109, 51, 'Farinha de trigo até dar o ponto', TRUE),
(719, 109, 118, 'Sal', FALSE),
(720, 109, 29, '½ kg de carne moída', FALSE),
(721, 109, 111, '200 gramas de presunto', FALSE),
(722, 109, 95, '200 grama de mussarela', FALSE),
(723, 109, 116, '1 copo de requeijão', FALSE),
(724, 110, 18, '2 kg de batata', TRUE),
(725, 110, 101, '3 ovos', TRUE),
(726, 110, 83, '3 colheres de manteiga', TRUE),
(727, 110, 72, '1 copo de leite', TRUE),
(728, 110, 51, '8 colheres de farinha', TRUE),
(729, 111, 99, '2 colheres (sopa) de óleo', TRUE),
(730, 111, 2, '1 abobrinha em rodelas', TRUE),
(731, 111, 25, '2 cubinhos de caldo Knorr (ou o tempero que desejar)', TRUE),
(732, 111, 48, '250 gramas de espaguete cozido "al dente"', TRUE),
(733, 111, 124, '1 ½ xícara (chá) de toucinho defumado picado', FALSE),
(734, 111, 123, '4 tomates sem peles e sementes, picados', FALSE),
(735, 111, 2, '1 abobrinha picadinha', FALSE),
(736, 111, 113, 'Queijo ralado a gosto', FALSE),
(737, 112, 20, '4 berinjelas médias', TRUE),
(738, 112, 99, '3 colheres de sopa de óleo', TRUE),
(739, 112, 113, 'Queijo a gosto', TRUE),
(740, 112, 92, 'Molho de tomate', TRUE),
(741, 112, 122, 'Tempero a gosto', FALSE),
(742, 112, 51, 'Farinha de trigo para empanar', FALSE),
(743, 112, 30, 'Cebola', FALSE),
(744, 112, 8, 'Alho', FALSE),
(745, 112, 34, 'Cheiro verde', FALSE),
(746, 113, 51, '5 xícaras de farinha de trigo', TRUE),
(747, 113, 99, '5 colheres (sopa) de óleo', TRUE),
(748, 113, 118, '1 colher (sopa) rasa de sal', TRUE),
(749, 113, 6, '1 xícara de água morna (ou um pouco mais)', TRUE),
(750, 113, 7, '1 colher (sopa) de aguardente', FALSE),
(751, 113, 51, 'Farinha de trigo para trabalhar a massa', FALSE),
(752, 114, 47, '300 gramas de ervilha', TRUE),
(753, 114, 99, '2 colheres (sopa) de óleo', TRUE),
(754, 114, 13, '2 xícaras de chá de arroz', TRUE),
(755, 114, 30, '1 cebola pequena picada', FALSE),
(756, 114, 123, '2 tomates sem peles e sem sementes picados', FALSE),
(757, 114, 122, 'Tempero a gosto', FALSE),
(758, 115, 32, '2 cenouras cozidas', TRUE),
(759, 115, 72, '1 copo de leite', TRUE),
(760, 115, 99, '1 ½ copos de óleo', TRUE),
(761, 115, 12, '2 colheres de amido de milho', TRUE),
(762, 115, 109, '1 pimentão médio', FALSE),
(763, 115, 30, '1 cebola média', FALSE),
(764, 115, 15, '100 g de azeitonas', FALSE),
(765, 115, 118, 'Sal', FALSE),
(766, 115, 34, 'Cheiro verde', FALSE),
(767, 115, 106, '1 pimenta vermelha', FALSE),
(768, 115, 49, '2 latas de extrato de tomate [citado apenas no preparo]', FALSE),
(769, 116, 1, '1 abacaxi', TRUE),
(770, 116, 6, '1 litro de água', TRUE),
(771, 116, 4, '2 copos de açúcar', TRUE),
(772, 116, 12, '4 colheres de maisena', TRUE),
(773, 116, 4, 'Açúcar a gosto', FALSE),
(774, 116, 44, '1 lata de creme de leite', FALSE),
(775, 117, 72, '500 ml de leite', TRUE),
(776, 117, 12, '2 colheres de sopa de maisena', TRUE),
(777, 117, 73, '1 lata de leite condensado', TRUE),
(778, 118, 30, '1 cebola grande', TRUE),
(779, 118, 8, '3 dentes de alho', TRUE),
(780, 118, 127, '1 litro de vinagre', TRUE),
(781, 118, 106, 'Pimenta a gosto', TRUE),
(782, 118, 88, '1 lata de massa de tomate grande', TRUE),
(783, 118, 99, '1 colher de óleo', FALSE),
(784, 118, 79, '1 folha de louro', FALSE),
(785, 118, 118, '½ colher de sal', FALSE),
(786, 119, 109, '2 pimentões', TRUE),
(787, 119, 8, '1 kg de alho', TRUE),
(788, 119, 30, '3 cebolas grandes', TRUE),
(789, 119, 32, '2 cenouras grandes', FALSE),
(790, 119, 109, '2 pimentões verdes', FALSE),
(791, 119, 107, '1 pimenta malagueta', FALSE),
(792, 119, 79, '4 folhas de louro', FALSE),
(793, 119, 31, '1 maço de cebolinha', FALSE),
(794, 119, 120, '1 maço de salsinha', FALSE),
(795, 119, 43, '3 cravos-da-índia', FALSE),
(796, 119, 118, 'Sal', FALSE),
(797, 120, 123, '1 kg de tomate maduro', TRUE),
(798, 120, 30, '1 cabeça de cebola grande', TRUE),
(799, 120, 8, '4 dentes de alho', TRUE),
(800, 120, 14, '1 xícara de chá de azeite', TRUE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;

INSERT INTO receita_ingredientes (id, receita_id, ingrediente_id, quantidade_original, obrigatorio) VALUES
(801, 120, 127, '1 xícara de chá de vinagre', TRUE),
(802, 120, 69, '1 xícara de chá de ketchup', TRUE),
(803, 120, 108, '1 colher de pimenta-do-reino', FALSE),
(804, 120, 79, '4 folhas de louro', FALSE),
(805, 120, 118, 'Sal', FALSE),
(806, 120, 34, 'Cheiro verde a gosto', FALSE)
ON CONFLICT (id) DO UPDATE SET receita_id=EXCLUDED.receita_id, ingrediente_id=EXCLUDED.ingrediente_id, quantidade_original=EXCLUDED.quantidade_original, obrigatorio=EXCLUDED.obrigatorio;
-- Conferência (esperado: 120 receitas, 806 vínculos, 609 obrigatórios, 197 opcionais)
SELECT (SELECT COUNT(*) FROM receitas) AS receitas,
       (SELECT COUNT(*) FROM ingredientes) AS ingredientes,
       (SELECT COUNT(*) FROM receita_ingredientes) AS vinculos,
       (SELECT COUNT(*) FROM receita_ingredientes WHERE obrigatorio) AS obrigatorios,
       (SELECT COUNT(*) FROM receita_ingredientes WHERE NOT obrigatorio) AS opcionais;
