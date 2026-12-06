# IMC Web no Linux

Use Node.js 24 com npm. Na raiz, rode `bash executar.sh` e abra http://127.0.0.1:3000. O servidor usa somente módulos nativos. Para encerrar, use Ctrl+C.

## Verificação

Com o servidor parado, rode `bash executar.sh testar`. O script faz uma instalação limpa, prepara o Chromium, roda as quatro suítes e verifica um pacote na porta 3001. Para usar navegador instalado, rode `CHROMIUM_PATH=/usr/bin/chromium bash executar.sh testar` ajustando o caminho. Use `PORT=3100 PORT_PACOTE=3101` como prefixo se as portas estiverem ocupadas.

- `npm run test:unit` verifica as regras e os limites de classificação.
- `npm run test:integration` requisita uma API HTTP real em porta temporária.
- `npm run test:functional` simula a resposta da API para isolar a interface.
- `npm run test:e2e` usa o navegador e o servidor reais.
- `npx playwright test` gera um relatório conjunto. Abra com `npx playwright show-report`.
- `npm run pacote` cria e testa dist/imc-web.tar.gz em diretório temporário, sem contêiner. Para verificar outra instalação, use `node scripts/conferir.mjs https://seu-projeto.vercel.app` com a URL real.

O cálculo aceita números positivos e finitos. A API classifica o valor arredondado a duas casas. Com 2 m, tanto 100 kg quanto 99,99 kg resultam em 25.00 e Sobrepeso. Exercício didático para adultos, sem armazenamento das medidas.

## Automação

O job qualidade executa os testes, o pacote Linux e a imagem Docker no runner do GitHub. A máquina do aluno dispensa Docker. A configuração vercel.json desativa a publicação automática pelo Git. Ative o modelo deploy.yml.exemplo em .github/workflows/deploy.yml por PR apenas após configurar os três secrets da Vercel. O job publicar depende da aprovação de qualidade-para-publicar na main.
