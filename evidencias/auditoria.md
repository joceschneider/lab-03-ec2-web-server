# Auditoria de evidências — Lab 03

Capturas de 26/11/2026. Foram analisadas 17 imagens: 8 selecionadas, 3 redundantes e 6 inadequadas. As cópias foram renomeadas; tarjas opacas e recortes de áreas periféricas foram usados para ocultar informações da conta, endereços, identificadores de recursos e elementos de outros ambientes. Os originais devem permanecer no backup privado.

## Evidências selecionadas

| Origem (sufixo do arquivo) | Arquivo revisado | Conteúdo |
|---|---|---|
| 224948 | `01-pagina-web-ec2.png` | Página do Lab 03 no endereço público; endereço ocultado na cópia. |
| 224641 | `02-tecnologias-e-arquitetura.png` | Descrição dos serviços e diagrama conceitual da página; não prova o redimensionamento. |
| 224709 | `03-quiz-interface.png` | Interface do quiz antes de responder. |
| 225508 | `04-quiz-resultado-5-de-5.png` | Resultado do quiz interativo: 5/5; endereço ocultado. |
| 225256 | `05-security-group-http.png` | Grupo Web Server security group, HTTP/TCP/80, origem 0.0.0.0/0; outros grupos ocultados. |
| 225333 | `06-protecao-encerramento-habilitada.png` | Confirmação de proteção habilitada e tipo t3.small. |
| 230348 | `07-teste-encerramento-bloqueado.png` | Erro de encerramento com disableApiTermination; t3.small, 3/3 verificações e us-west-2a. |
| 230354 | `08-protecao-desmarcada-antes-de-salvar.png` | Opção desmarcada no diálogo; não comprova salvamento ou encerramento. |

## Redundantes

- 224515: página inicial sem barra de endereço; substituída por 224948.
- 224537: conteúdo da página parcialmente repetido na captura de tecnologias e arquitetura.
- 224741: parte do quiz e rodapé; substituída pelas capturas do quiz completo e do resultado.

## Inadequadas para publicação

- 224948-2, 225256-2, 225333-2, 225508-2, 230348-2, 230354-2: capturas da outra tela do Mac, com conversas, navegação, documentação ou outros projetos; não são evidências da execução.

## Limitações

- O console confirma o tipo final t3.small, não o tipo inicial t3.micro.
- Não há imagem do volume EBS nem das métricas do CloudWatch.
- Não há confirmação visual do encerramento final da instância selecionada nem do End Lab. A captura que mostra outra instância encerrada não comprova o encerramento desta execução.
- O terminal da página é simulado e os números de redimensionamento são valores previstos pelo roteiro.
- O HTTP 200 OK foi registrado no retorno do Terminal do usuário, fora deste ZIP.
