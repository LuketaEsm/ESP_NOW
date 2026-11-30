# Receptor dos alunos com ESP32 DevKit V1

Entrega da Aula 12 para receber o broadcast do professor. A atividade do aluno é gravar o firmware pronto, conectar sua placa ao painel e demonstrar recepção. Não exige editar código, criar fluxos Node-RED ou gerar pressão.

Leia **Instrucoes_Aluno_Receptor.docx** e **LEIA_PRIMEIRO.txt**.

## Configuração comum à turma

- Placa: DOIT ESP32 DEVKIT V1, ESP32 clássico.
- Pacote Arduino: esp32 by Espressif Systems 3.3.11.
- Firmware: ESP32_Receptor/ESP32_Receptor.ino.
- Rádio: ESP-NOW broadcast, canal 6.
- Equipe: 1 em todos os receptores, igual ao transmissor.
- Serial: 115200 baud; COM depende de cada computador.
- Painel local: http://127.0.0.1:1882/.
- Modo DEMO desabilitado para que a atividade use dados do transmissor.

## Preparação pelo professor

Instalar Node.js com npm, Arduino IDE e o pacote ESP32 antes da aula. Preparar os drivers USB correspondentes às placas usadas. Executar Preparar_Ambiente.cmd em cada computador com acesso à Internet. A cena e o fluxo já estão compilados neste pacote. Não distribuir node_modules de um PC como substituto da instalação local.

Para 30 demonstrações simultâneas, disponibilizar 30 placas, 30 cabos de dados e 30 estações. Uma cópia idêntica de Receptor é usada em todas elas; o número do aluno não altera a equipe. Não é necessário cadastrar os MACs dos 30 receptores no transmissor. Validar a recepção em cada bancada; não houve ensaio físico com 30 placas nesta preparação.

O professor mantém PC1 ligado, canal 6, equipe 1, AUTO e transmissão efetiva. Além de Geradas, verificar Rádio concluídas. Para a evidência coletiva, enviar 5,00 bar em TESTE e depois voltar a AUTO. Não solicitar resposta por rádio de cada aluno.

## Operação

Gravar o sketch na DevKit V1, fechar Monitor Serial, executar Iniciar_Receptor.cmd e conectar a COM no painel. Sem senha de Wi-Fi ou endereço IP do professor. O endereço 127.0.0.1 sempre é local.

Os controles de compressor virtual não fazem parte da entrega exigida. Demonstração aceita: identificação USB, modo ESP-NOW, origem do professor, pressão atual e contador/sequência evoluindo, com captura de tela identificada pelo aluno.

## Arquivos técnicos

src e web contêm os fontes, scripts gera o fluxo, public contém o painel pronto, runtime/flows.json é o fluxo executado. npm run build regenera fluxo e painel; só o professor precisa usar esse comando ao alterar o projeto. npm test verifica a lógica.

Os arquivos de licença Babylon.js acompanham a distribuição. Não utilizar binários da C3 nesta DevKit; o aluno grava o arquivo .ino com o alvo correto.
