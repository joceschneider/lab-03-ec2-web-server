# Lab 03 — Amazon EC2: Web Server

Projeto educacional independente | Escola da Nuvem — AWS re/Start | Minha Jornada Cloud

## Objetivo

Provisionar e administrar um servidor web Apache em Amazon EC2, automatizar a configuração inicial por Bash/User Data e praticar controles de acesso, monitoramento, redimensionamento e encerramento seguro de recursos.

## Contexto e arquitetura

Execução manual em 26/11/2026 no ambiente educacional AWS/Vocareum, com Amazon Linux 2023 e Lab VPC. O fluxo de acesso é navegador → HTTP/80 → Security Group → EC2/Apache → HTML. Amazon EBS fornece armazenamento em blocos; CloudWatch é a ferramenta de monitoramento prevista no roteiro. O acesso SSH não foi exigido pelo laboratório.

## Tecnologias

Amazon EC2, Amazon EBS, Security Groups, Amazon CloudWatch, Amazon Linux 2023, Apache HTTP Server, Bash, User Data, HTML, CSS e JavaScript.

## Execução manual e validação

| Etapa | Resultado registrado |
| --- | --- |
| Provisionamento | Instância Web Server em us-west-2, AZ us-west-2a; tipo inicial previsto t3.micro. |
| Configuração do Apache | Página recuperada do servidor com HTTP/1.1 200 OK. |
| Security Group | Regra de entrada HTTP/TCP/80 documentada. |
| Redimensionamento | Tipo final t3.small e 3/3 verificações confirmados pelo console. Alteração inicial e EBS 8 → 10 GiB informados, sem evidência independente do volume. |
| Monitoramento | Etapa informada como realizada, sem captura de métricas. |
| Proteção contra encerramento | Habilitação e tentativa de encerramento bloqueada documentadas. |
| Encerramento | Desmarcação da proteção registrada antes de salvar; exclusão e End Lab informados, sem captura conclusiva. |
| Quiz da página | 5 de 5 respostas corretas. |

## Arquivos e automação

- `website/index-original-ec2.html`: HTML recuperado da execução manual.
- `website/index.html`: edição para portfólio, com Identidade visual padronizada, rodapé profissional e cinco nuvens animadas.
- `scripts/user-data-reconstruido.sh`: reconstrução a partir do HTML recuperado, não uma exportação direta do console.
- `scripts/user-data.sh`: versão para uma futura execução, com a página padronizada.

Validação de sintaxe com `bash -n`. A edição para portfólio não foi implantada na EC2 original. Terraform implementado e validado localmente. GitHub Actions executado com sucesso.

## Evidências

As 17 capturas originais foram auditadas; 8 foram selecionadas, 3 eram redundantes e 6 inadequadas. Os originais ficam em backup privado, fora do Git. Consulte [a auditoria](evidencias/auditoria.md) para os limites da comprovação e [o status HTTP](evidencias/http-status.txt) para a resposta do servidor.

| Evidência | Arquivo |
| --- | --- |
| Página funcionando | [01](evidencias/01-pagina-web-ec2.png) |
| Tecnologias e arquitetura conceitual | [02](evidencias/02-tecnologias-e-arquitetura.png) |
| Interface do quiz | [03](evidencias/03-quiz-interface.png) |
| Resultado do quiz | [04](evidencias/04-quiz-resultado-5-de-5.png) |
| Security Group HTTP | [05](evidencias/05-security-group-http.png) |
| Proteção habilitada | [06](evidencias/06-protecao-encerramento-habilitada.png) |
| Encerramento bloqueado | [07](evidencias/07-teste-encerramento-bloqueado.png) |
| Proteção desmarcada | [08](evidencias/08-protecao-desmarcada-antes-de-salvar.png) |

## Aprendizados

- Automatização da instalação e inicialização do Apache.
- Diferença entre controle de acesso à rede e disponibilidade do serviço.
- Ciclo de vida de instâncias e volumes persistentes.
- Proteção contra encerramento e importância da limpeza de recursos.
- Preservação e auditoria de evidências sem expor dados da conta.



## Infraestrutura como código — Terraform

A infraestrutura foi implementada como código para reproduzir
o laboratório manual em um ambiente AWS autorizado.

| Recurso | Configuração |
| --- | --- |
| Região | us-west-2 |
| Sistema operacional | Amazon Linux 2023 |
| Instância inicial | t3.micro |
| Instância final prevista | t3.small |
| Volume inicial | 8 GiB |
| Volume final previsto | 10 GiB |
| Tipo de volume | gp3 |
| Criptografia EBS | Habilitada |
| IMDSv2 | Obrigatório |
| SSH | Desabilitado |
| HTTP | Configurável |
| Proteção contra encerramento | Configurável |
| Monitoramento | CloudWatch básico |
| Servidor web | Apache |
| Automação | Bash e User Data |

A criptografia EBS e a exigência de IMDSv2 são melhorias
da versão automatizada.

### Validação local

Realizada em 26/11/2026 no macOS ARM64.

| Validação | Resultado |
| --- | --- |
| Terraform 1.16.5 | Aprovado |
| AWS Provider 6.74.0 | Instalado |
| terraform fmt | Aprovado |
| terraform init | Aprovado |
| terraform validate | Aprovado |
| bash -n | Aprovado |
| Lock file macOS ARM64 | Configurado |
| Lock file Linux AMD64 | Configurado |

Resultado registrado:

    Success! The configuration is valid.

Nenhum recurso AWS foi criado na validação local.
Terraform plan e apply ainda não foram executados.

### Reprodução futura

A partir da pasta deste laboratório:

    cd terraform
    terraform fmt -check -recursive
    terraform init -backend=false -input=false
    terraform validate -no-color

Para provisionamento futuro, utilizar uma AMI e subnet
válidas de um ambiente AWS autorizado.

Sequência planejada:

1. Provisionar t3.micro com EBS de 8 GiB.
2. Validar o bloqueio inicial do HTTP.
3. Habilitar HTTP e validar o Apache.
4. Redimensionar para t3.small e 10 GiB.
5. Validar novamente o servidor.
6. Testar a proteção contra encerramento.
7. Desabilitar a proteção e destruir os recursos.

Revisar o plano antes de cada aplicação.
O volume EBS não pode ser reduzido diretamente.
Alterar User Data não garante sua reexecução.

## Integração contínua — GitHub Actions

Workflow exclusivo: terraform-ci.yml.

O pipeline realiza:

- Validação da sintaxe Bash.
- Verificação do tamanho do User Data.
- Verificação da versão Terraform.
- Terraform fmt.
- Terraform init com lock file.
- Terraform validate.

O pipeline não realiza deploy na AWS.

Status: execução remota aprovada.

## Segurança e boas práticas

- Credenciais AWS não versionadas.
- Estados e planos Terraform não publicados.
- Lock file versionado.
- Evidências originais preservadas em backup privado.
- Oito imagens selecionadas após auditoria.
- HTTP público utilizado em contexto educacional.
- HTTPS recomendado para ambientes de produção.

## Portfólio

A versão estática permite apresentar o laboratório
sem manter uma instância EC2 em execução.

A página possui cinco nuvens animadas, identidade visual
padronizada, links profissionais e quiz interativo.

O terminal animado é uma demonstração educacional,
não um monitoramento em tempo real.

## Próximas etapas

- [x] Execução manual do laboratório.
- [x] Validação HTTP 200 OK.
- [x] Auditoria e organização das evidências.
- [x] Padronização visual.
- [x] Implementação do Terraform.
- [x] Validação local do Terraform.
- [x] Criação do GitHub Actions.
- [x] Publicação no GitHub.
- [x] Validação remota do GitHub Actions.
- [x] Publicação no GitHub Pages.
- [ ] Divulgação no LinkedIn.
- [ ] Execução futura do Terraform na AWS.

---

**Minha Jornada Cloud**

*The Sky Is Not the Limit.*

Powered by AWS. Built with curiosity, determination & coffee.


## Resultado final da publicacao

| Validacao | Resultado |
| --- | --- |
| GitHub Actions | Success |
| Execucao inicial do CI | 26 segundos |
| Commit validado pelo CI | b048815 |
| Terraform | Validado localmente e em CI |
| Servidor original EC2 | HTTP 200 OK |
| GitHub Pages | HTTPS 200 OK |
| Integridade do HTML publicado | Confirmada |
| Identidade visual | Minha Jornada Cloud |

### Demonstracao publica

https://joceschneider.github.io/lab-03-ec2-web-server/

A pagina foi originalmente hospedada no Amazon EC2
durante o laboratorio educacional e posteriormente
publicada no GitHub Pages.

O provisionamento via Terraform na AWS permanece
como uma etapa futura. O pipeline CI nao realiza deploy.

---

**Minha Jornada Cloud**

*The Sky Is Not the Limit.*
