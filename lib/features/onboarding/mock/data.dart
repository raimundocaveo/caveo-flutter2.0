class FormMock {
  static Map<String, dynamic> data = {
    'header': {'currentQuestion': ''},
    'form': [
      {
        'id': 'question_1',
        'title': 'O que você ddddpretende?',
        'kind': 'multiple_choice',
        'description':
            'Caso ainda não tenha CNPJ, abrimos para você. Caso já possua, fazemos a mudança de contabilidade sem burocracia',
        'label': '',
        'feedback': 'Ótimo! Insira seus documentos já existentes na carteira em Menu -> Carteira de Documentos',
        'answer': [
          {'label': 'Abrir minha empresa', 'response': '', 'value': '', 'next': 'question_2'},
          {'label': 'Trocar de contabilidade', 'response': '', 'value': '', 'next': 'end'}
        ]
      },
      {
        'id': 'question_2',
        'title': 'Nome completo da Mãe',
        'kind': 'text',
        'description': '',
        'label': 'nome_completo_mae',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_3'}
        ]
      },
      {
        'id': 'question_3',
        'title': 'Quanto você pretende ganhar com seus plantões nos próximos 12 meses?',
        'kind': 'multiple_choice',
        'description':
            'Sabemos que esse momento é cheio de incertezas, mas o propósito é que tenhamos uma ideia para te encaixar na melhor taxa de imposto possível 🙂',
        'label': 'form_previsao_de_faturamento',
        'answer': [
          {'label': 'até R\$10.000/mês', 'response': '', 'value': 'ATÉ 10 MIL', 'next': 'question_4'},
          {'label': 'de R\$10.000 à R\$25.000/mês', 'response': '', 'value': '10 - 25 MIL', 'next': 'question_4'},
          {'label': 'acima de R\$25.000/mês', 'response': '', 'value': 'MAIS DE 25 MIL', 'next': 'question_4'}
        ]
      },
      {
        'id': 'question_4',
        'title': 'Você já recebe através de algum outro trabalho?',
        'kind': 'multiple_choice',
        'description':
            'Caso você trabalhe em outro lugar, seja sua empresa ou algum emprego de carteira assinada, você deve responder que sim.\nCaso tenha somente uma bolsa de estudos/residência pode responder que não.',
        'label': 'form_ja_recebe',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_5'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'question_6'}
        ]
      },
      {
        'id': 'question_5',
        'title':
            'Como você respondeu sim na pergunta anterior, precisamos que você nos diga por onde você recebe e quanto!',
        'kind': 'text',
        'description': 'Aqui você pode escrever: "CLT - R\$2.000/mês", por exemplo.',
        'label': 'form_descricao_emprego_atual',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_6'}
        ]
      },
      {
        'id': 'question_6',
        'title': 'Ótimo! E você tem algum outro CNPJ em seu nome?',
        'kind': 'multiple_choice',
        'description': '',
        'label': 'form_possui_outro_cnpj',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_7'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'question_7'}
        ]
      },
      {
        'id': 'question_7',
        'title': 'Quando você pretende dar plantão utilizando a PJ Médica?',
        'kind': 'multiple_choice',
        'description': '',
        'label': 'form_previsao_uso_pj',
        'answer': [
          {'label': 'Assim que abrir a empresa', 'response': '', 'value': 'IMEDIATO', 'next': 'question_8'},
          {'label': 'Daqui a 1-3 meses', 'response': '', 'value': '1-3 MESES', 'next': 'question_8'},
          {'label': 'Ainda não tenho planos', 'response': '', 'value': 'SEM PLANOS', 'next': 'question_8'}
        ]
      },
      {
        'id': 'question_8',
        'title': 'Você possui Concurso Público?',
        'kind': 'multiple_choice',
        'description': '',
        'label': 'form_possui_concurso_publico',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_9'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'question_9'}
        ]
      },
      {
        'id': 'question_9',
        'title': 'Você possui CNH?',
        'kind': 'multiple_choice',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': '', 'next': 'question_10'},
          {'label': 'Não', 'response': '', 'value': '', 'next': 'question_11'}
        ]
      },
      {
        'id': 'question_10',
        'title': 'Envio da CNH',
        'kind': 'file',
        'description': '',
        'label': 'url_cnh',
        'answer': [
          {'label': 'cnh', 'response': '', 'value': '', 'next': 'question_12'}
        ]
      },
      {
        'id': 'question_11',
        'title': 'Envio do RG',
        'kind': 'file',
        'description': '',
        'label': 'url_rg',
        'answer': [
          {'label': 'rg', 'response': '', 'value': '', 'next': 'question_38'}
        ]
      },
      {
        'id': 'question_12',
        'title': 'Envio do Título de Eleitor',
        'kind': 'file',
        'description': '',
        'label': 'titulo_de_eleitor_1',
        'answer': [
          {'label': 'tituloDeEleitor', 'response': '', 'value': '', 'next': 'question_13'}
        ]
      },
      {
        'id': 'question_13',
        'title': 'Você possui CRM?',
        'kind': 'multiple_choice',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_14'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'question_16'}
        ]
      },
      {
        'id': 'question_14',
        'title': 'Digite seu CRM',
        'kind': 'crm',
        'description': '',
        'label': 'numero_crm_1',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_15'}
        ]
      },
      {
        'id': 'question_15',
        'title': 'Envie aqui o comprovante do seu CRM',
        'kind': 'file',
        'description': '',
        'label': 'url_crm_1',
        'answer': [
          {'label': 'crm', 'response': '', 'value': '', 'next': 'question_16'}
        ]
      },
      {
        'id': 'question_16',
        'title': 'Qual o seu estado Civil?',
        'kind': 'multiple_choice',
        'description': '',
        'label': 'estado_civil',
        'answer': [
          {'label': 'Solteiro(a)', 'response': '', 'value': 'SOLTEIRO', 'next': 'question_18'},
          {'label': 'União Estável', 'response': '', 'value': 'UNIAO ESTAVEL', 'next': 'question_18'},
          {'label': 'Casado(a)', 'response': '', 'value': 'CASADO', 'next': 'question_17'},
          {'label': 'Separado(a)', 'response': '', 'value': 'SEPARADO', 'next': 'question_18'},
          {'label': 'Divorciado(a)', 'response': '', 'value': 'DIVORCIADO', 'next': 'question_18'}
        ]
      },
      {
        'id': 'question_17',
        'title': 'Qual o seu regime de bens?',
        'kind': 'multiple_choice',
        'description': '',
        'label': 'regime_de_bens',
        'answer': [
          {
            'label': 'Comunhão Universal de Bens',
            'response': '',
            'value': 'COMUNHAO UNIVERSAL DE BENS',
            'next': 'question_18'
          },
          {
            'label': 'Comunhão Parcial de Bens',
            'response': '',
            'value': 'COMUNHAO PARCIAL DE BENS',
            'next': 'question_18'
          },
          {
            'label': 'Regime de Separação de Bens',
            'response': '',
            'value': 'REGIME DE SEPARACAO DE BENS',
            'next': 'question_18'
          }
        ]
      },
      {
        'id': 'question_18',
        'title': 'Qual o seu estado de nascimento?',
        'kind': 'dropdown',
        'description': '',
        'label': 'uf_de_nascimento_1',
        'answer': [
          {'label': 'Acre', 'response': '', 'value': 'AC', 'next': 'question_19'},
          {'label': 'Alagoas', 'response': '', 'value': 'AL', 'next': 'question_19'},
          {'label': 'Amapá', 'response': '', 'value': 'AP', 'next': 'question_19'},
          {'label': 'Amazonas', 'response': '', 'value': 'AM', 'next': 'question_19'},
          {'label': 'Bahia', 'response': '', 'value': 'BA', 'next': 'question_19'},
          {'label': 'Ceará', 'response': '', 'value': 'CE', 'next': 'question_19'},
          {'label': 'Distrito Federal', 'response': '', 'value': 'DF', 'next': 'question_19'},
          {'label': 'Espírito Santo', 'response': '', 'value': 'ES', 'next': 'question_19'},
          {'label': 'Goiás', 'response': '', 'value': 'GO', 'next': 'question_19'},
          {'label': 'Maranhão', 'response': '', 'value': 'MA', 'next': 'question_19'},
          {'label': 'Mato Grosso', 'response': '', 'value': 'MT', 'next': 'question_19'},
          {'label': 'Mato Grosso do Sul', 'response': '', 'value': 'MS', 'next': 'question_19'},
          {'label': 'Minas Gerais', 'response': '', 'value': 'MG', 'next': 'question_19'},
          {'label': 'Pará', 'response': '', 'value': 'PA', 'next': 'question_19'},
          {'label': 'Paraíba', 'response': '', 'value': 'PB', 'next': 'question_19'},
          {'label': 'Paraná', 'response': '', 'value': 'PR', 'next': 'question_19'},
          {'label': 'Pernambuco', 'response': '', 'value': 'PE', 'next': 'question_19'},
          {'label': 'Piauí', 'response': '', 'value': 'PI', 'next': 'question_19'},
          {'label': 'Rio de Janeiro', 'response': '', 'value': 'RJ', 'next': 'question_19'},
          {'label': 'Rio Grande do Norte', 'response': '', 'value': 'RN', 'next': 'question_19'},
          {'label': 'Rio Grande do Sul', 'response': '', 'value': 'RS', 'next': 'question_19'},
          {'label': 'Rondônia', 'response': '', 'value': 'RO', 'next': 'question_19'},
          {'label': 'Roraima', 'response': '', 'value': 'RR', 'next': 'question_19'},
          {'label': 'Santa Catarina', 'response': '', 'value': 'SC', 'next': 'question_19'},
          {'label': 'São Paulo', 'response': '', 'value': 'SP', 'next': 'question_19'},
          {'label': 'Sergipe', 'response': '', 'value': 'SE', 'next': 'question_19'},
          {'label': 'Tocantins', 'response': '', 'value': 'TO', 'next': 'question_19'},
        ]
      },
      {
        'id': 'question_19',
        'title': 'Qual o seu município de nascimento?',
        'kind': 'text',
        'description': '',
        'label': 'municipio_de_nascimento_1',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_20'}
        ]
      },
      {
        'id': 'question_20',
        'title': 'Qual sua senha do gov.br?',
        'kind': 'password',
        'description':
            'Para acessar sua senha do .gov, você precisa acessar o site gov.br e fazer seu login com seu CPF.\nCaso não deseje passar a sua senha do gov.br, poderemos abrir sua empresa com o certificado digital que iremos fazer nas próximas etapas!',
        'label': 'senha_gov_br_1',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_21'}
        ]
      },
      {
        'id': 'question_21',
        'title':
            'Muito bem! Estamos quase lá, já recebemos as suas informações pessoais!\nA partir de agora vamos falar da sua empresa, ok?',
        'kind': 'multiple_choice',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Ok!', 'response': '', 'value': '', 'next': 'question_22'}
        ]
      },
      {
        'id': 'question_22',
        'title': 'Você pretende ter algum sócio na empresa?',
        'kind': 'multiple_choice',
        'description':
            'Como alguns hospitais pedem para que a PJ tenha mais de um sócio,\nalguns médicos optam por adicionar mais uma pessoa que não irá utilizar o CNPJ no contrato social.',
        'label': 'planeja_outros_socios',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_23'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'question_23'}
        ]
      },
      {
        'id': 'question_23',
        'title': 'Agora você vai escolher duas razões sociais para sua empresa, e depois um nome fantasia.',
        'kind': 'multiple_choice',
        'description':
            'Ex: CAVEO MEDICINA ESPORTIVA LTDA / CAVEO SERVIÇOS MÉDICOS LTDA / CAVEO ASSISTENCIA MEDICA LTDA.\nNome Fantasia:Aquele que todo mundo vai conhecer.\nEx: CAVEO',
        'label': '',
        'answer': [
          {'label': 'Ok!', 'response': '', 'value': '', 'next': 'question_24'}
        ]
      },
      {
        'id': 'question_24',
        'title': 'Qual nome você deseja para sua empresa?',
        'kind': 'text',
        'description':
            'Ex: CAVEO MEDICINA ESPORTIVA LTDA / CAVEO SERVIÇOS MÉDICOS LTDA / CAVEO ASSISTENCIA MEDICA LTDA.\nColoque apenas uma opção aqui.',
        'label': 'razao_social_1',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_25'}
        ]
      },
      {
        'id': 'question_25',
        'title': 'Coloque uma segunda opção de nome para sua empresa',
        'kind': 'text',
        'description':
            'Ex: CAVEO MEDICINA ESPORTIVA LTDA / CAVEO SERVIÇOS MÉDICOS LTDA / CAVEO ASSISTENCIA MEDICA LTDA.\nColoque apenas uma opção aqui.',
        'label': 'razao_social_2',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_26'}
        ]
      },
      {
        'id': 'question_26',
        'title': 'Coloque aqui o nome fantasia da sua empresa',
        'kind': 'text',
        'description': 'Aquele que todo mundo vai conhecer.\nEx: CAVEO',
        'label': 'nome_fantasia',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_27'}
        ]
      },
      {
        'id': 'question_27',
        'title': 'Informe seu CEP',
        'kind': 'number',
        'description': 'Apenas números!',
        'label': 'cep_residencial',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_39'}
        ]
      },
      {
        'id': 'question_28',
        'title': 'Comprovante de Endereço Residencial',
        'kind': 'file',
        'description': 'Documento digital ou foto nítida.\nDocumentos em nomes de terceiros também serão aceitos.',
        'label': 'comprovante_endereco',
        'answer': [
          {'label': 'comprovanteDeResidencia', 'response': '', 'value': '', 'next': 'question_29'}
        ]
      },
      {
        'id': 'question_29',
        'title': 'Qual será o endereço da sua empresa?',
        'kind': 'multiple_choice',
        'description':
            'Endereço Comercial: Você poderá utilizar o seu próprio endereço comercial ou de algum familiar próximo caso esse endereço seja apenas ponto de contato, ou seja, servirá para recebimentos de correspondência, não existirá nada da sua empresa no local.\n\nEndereço Virtual: Caso não tenha um endereço para utilizar, recomendamos o aluguel de um endereço virtual que terá um custo mensal a partir de R\$ 39,00.\n\nEndereço Residencial: Vale sempre alertar do uso da residência como domicílio fiscal da empresa pode trazer alguns problemas para seu imóvel e para sua empresa.',
        'label': 'tipo_de_endereco',
        'answer': [
          {
            'label': 'Quero utilizar o meu endereço residencial',
            'response': '',
            'value': 'RESIDENCIAL',
            'next': 'question_35'
          },
          {
            'label': 'Quero utilizar o endereço virtual (coworking)',
            'response': '',
            'value': 'VIRTUAL',
            'next': 'question_32'
          },
          {
            'label': 'Quero utilizar o endereço comercial ou outro endereço',
            'response': '',
            'value': 'OUTRO',
            'next': 'question_35'
          }
        ]
      },
      {
        'id': 'question_30',
        'title': 'Informe o CEP do endereço fiscal?',
        'kind': 'number',
        'description': 'Apenas números',
        'label': 'cep_fiscal',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_35_2'}
        ]
      },
      {
        'id': 'question_31',
        'title': 'O endereço que você deseja utilizar é em São Paulo/SP?',
        'kind': 'multiple_choice',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_29_2'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'question_29_3'}
        ]
      },
      {
        'id': 'question_32',
        'title':
            'Ótimo! Em breve nossa equipe irá falar com você para orientar quanto aos próximos passos do seu Endereço Virtual.',
        'kind': 'multiple_choice',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Ok!', 'response': '', 'value': '', 'next': 'question_36'}
        ]
      },
      {
        'id': 'question_33',
        'title': 'Espelho do IPTU',
        'kind': 'file',
        'description': 'Precisamos que você nos encaminhe o espelho do IPTU do endereço que você deseja utilizar.',
        'label': 'url_iptu_1',
        'answer': [
          {'label': 'iptu', 'response': '', 'value': '', 'next': 'question_40'}
        ]
      },
      {
        'id': 'question_34',
        'title': 'Comprovante de endreço fiscal',
        'kind': 'file',
        'description': 'Documento digital ou foto nítida.\nDocumentos em nomes de terceiros também serão aceitos.',
        'label': 'url_comprovante_endereco_fiscal',
        'answer': [
          {'label': 'comprovanteDeEnderecoFiscal', 'response': '', 'value': '', 'next': 'question_36'}
        ]
      },
      {
        'id': 'question_35',
        'title': 'Qual o número do IPTU?',
        'kind': 'number',
        'description': 'Apenas números',
        'label': 'form_iptu',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_33'}
        ]
      },
      {
        'id': 'question_36',
        'title': 'Você possui Certificado Digital?',
        'kind': 'multiple_choice',
        'description': '',
        'label': 'possui_e_cpf',
        'feedback':
            'Você será atualizado de todo o processo de abertura através do app. Entraremos em contato caso necessário, não se preocupe. Desde já, equipe Caveo te dá uma boas-vindas ao app!',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_37'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'end'}
        ]
      },
      {
        'id': 'question_37',
        'title': 'Vamos agendar a sua videoconferência para criação do Certificado Digital (E-CPF)?',
        'kind': 'text',
        'description':
            'Nós fornecemos o Certificado Digital gratuito por 1 ano!\n\nInformações para o agendamento: sempre 1 dia após a finalização do formulário. Horários disponíveis: Segunda a Sexta-Feira das 8:00 às 11:00 e 14:30 às 17:30. \n\nPor favor, informar dois horários, o mais rápido possível!\nExemplo: 05/12, às 16:30 ou 05/12, às 17:00.',
        'label': 'detalhe_agendamento_e_cpf',
        'feedback':
            'Você será atualizado de todo o processo de abertura através do app. Entraremos em contato caso necessário, não se preocupe. Desde já, equipe Caveo te dá uma boas-vindas ao app!',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'end'}
        ]
      },
      {
        'id': 'question_38',
        'title': 'Envio do CPF',
        'kind': 'file',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'cpf', 'response': '', 'value': '', 'next': 'question_12'}
        ]
      },
      {
        'id': 'question_28_2',
        'title': 'Comprovante de Endereço Residencial',
        'kind': 'file',
        'description': 'Documento digital ou foto nítida.\nDocumentos em nomes de terceiros também serão aceitos.',
        'label': 'comprovante_endereco',
        'answer': [
          {'label': 'comprovanteDeResidencia', 'response': '', 'value': '', 'next': 'question_31'}
        ]
      },
      {
        'id': 'question_28_3',
        'title': 'Comprovante de Endereço Residencial',
        'kind': 'file',
        'description': 'Documento digital ou foto nítida.\nDocumentos em nomes de terceiros também serão aceitos.',
        'label': 'comprovante_endereco',
        'answer': [
          {'label': 'comprovanteDeResidencia', 'response': '', 'value': '', 'next': 'question_29_4'}
        ]
      },
      {
        'id': 'question_39',
        'title': 'Em qual estado deseja abrir sua empresa?',
        'kind': 'dropdown',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Acre', 'response': '', 'value': 'AC', 'next': 'question_28'},
          {'label': 'Alagoas', 'response': '', 'value': 'AL', 'next': 'question_28'},
          {'label': 'Amapá', 'response': '', 'value': 'AP', 'next': 'question_28'},
          {'label': 'Amazonas', 'response': '', 'value': 'AM', 'next': 'question_28'},
          {'label': 'Bahia', 'response': '', 'value': 'BA', 'next': 'question_28'},
          {'label': 'Ceará', 'response': '', 'value': 'CE', 'next': 'question_41'},
          {'label': 'Distrito Federal', 'response': '', 'value': 'DF', 'next': 'question_28'},
          {'label': 'Espírito Santo', 'response': '', 'value': 'ES', 'next': 'question_28'},
          {'label': 'Goiás', 'response': '', 'value': 'GO', 'next': 'question_28'},
          {'label': 'Maranhão', 'response': '', 'value': 'MA', 'next': 'question_28'},
          {'label': 'Mato Grosso', 'response': '', 'value': 'MT', 'next': 'question_28'},
          {'label': 'Mato Grosso do Sul', 'response': '', 'value': 'MS', 'next': 'question_28'},
          {'label': 'Minas Gerais', 'response': '', 'value': 'MG', 'next': 'question_28'},
          {'label': 'Pará', 'response': '', 'value': 'PA', 'next': 'question_28'},
          {'label': 'Paraíba', 'response': '', 'value': 'PB', 'next': 'question_28'},
          {'label': 'Paraná', 'response': '', 'value': 'PR', 'next': 'question_28'},
          {'label': 'Pernambuco', 'response': '', 'value': 'PE', 'next': 'question_28'},
          {'label': 'Piauí', 'response': '', 'value': 'PI', 'next': 'question_28'},
          {'label': 'Rio de Janeiro', 'response': '', 'value': 'RJ', 'next': 'question_28'},
          {'label': 'Rio Grande do Norte', 'response': '', 'value': 'RN', 'next': 'question_28'},
          {'label': 'Rio Grande do Sul', 'response': '', 'value': 'RS', 'next': 'question_28'},
          {'label': 'Rondônia', 'response': '', 'value': 'RO', 'next': 'question_28'},
          {'label': 'Roraima', 'response': '', 'value': 'RR', 'next': 'question_28'},
          {'label': 'Santa Catarina', 'response': '', 'value': 'SC', 'next': 'question_28'},
          {'label': 'São Paulo', 'response': '', 'value': 'SP', 'next': 'question_28_2'},
          {'label': 'Sergipe', 'response': '', 'value': 'SE', 'next': 'question_28'},
          {'label': 'Tocantins', 'response': '', 'value': 'TO', 'next': 'question_28'},
        ]
      },
      {
        'id': 'question_29_2',
        'title': 'Qual será o endereço da sua empresa?',
        'kind': 'multiple_choice',
        'description':
            'Endereço Comercial: Você poderá utilizar o seu próprio endereço comercial ou de algum familiar próximo caso esse endereço seja apenas ponto de contato, ou seja, servirá para recebimentos de correspondência, não existirá nada da sua empresa no local.\n\nEndereço Virtual: Caso não tenha um endereço para utilizar, recomendamos o aluguel de um endereço virtual que terá um custo mensal a partir de R\$ 39,00.\n\nEndereço Residencial: Vale sempre alertar do uso da residência como domicílio fiscal da empresa pode trazer alguns problemas para seu imóvel e para sua empresa.',
        'label': 'tipo_de_endereco',
        'answer': [
          {
            'label': 'Quero utilizar o meu endereço residencial',
            'response': '',
            'value': 'RESIDENCIAL',
            'next': 'question_36'
          },
          {
            'label': 'Quero utilizar o endereço virtual (coworking)',
            'response': '',
            'value': 'VIRTUAL',
            'next': 'question_32'
          },
          {
            'label': 'Quero utilizar o endereço comercial ou outro endereço',
            'response': '',
            'value': 'OUTRO',
            'next': 'question_30'
          }
        ]
      },
      {
        'id': 'question_29_3',
        'title': 'Qual será o endereço da sua empresa?',
        'kind': 'multiple_choice',
        'description':
            'Endereço Comercial: Você poderá utilizar o seu próprio endereço comercial ou de algum familiar próximo caso esse endereço seja apenas ponto de contato, ou seja, servirá para recebimentos de correspondência, não existirá nada da sua empresa no local.\n\nEndereço Virtual: Caso não tenha um endereço para utilizar, recomendamos o aluguel de um endereço virtual que terá um custo mensal a partir de R\$ 39,00.\n\nEndereço Residencial: Vale sempre alertar do uso da residência como domicílio fiscal da empresa pode trazer alguns problemas para seu imóvel e para sua empresa.',
        'label': 'tipo_de_endereco',
        'answer': [
          {
            'label': 'Quero utilizar o meu endereço residencial',
            'response': '',
            'value': 'RESIDENCIAL',
            'next': 'question_35_2'
          },
          {
            'label': 'Quero utilizar o endereço virtual (coworking)',
            'response': '',
            'value': 'VIRTUAL',
            'next': 'question_32'
          },
          {
            'label': 'Quero utilizar o endereço comercial ou outro endereço',
            'response': '',
            'value': 'OUTRO',
            'next': 'question_30'
          }
        ]
      },
      {
        'id': 'question_29_4',
        'title': 'Qual será o endereço da sua empresa?',
        'kind': 'multiple_choice',
        'description':
            'Endereço Comercial: Você poderá utilizar o seu próprio endereço comercial ou de algum familiar próximo caso esse endereço seja apenas ponto de contato, ou seja, servirá para recebimentos de correspondência, não existirá nada da sua empresa no local.\n\nEndereço Virtual: Caso não tenha um endereço para utilizar, recomendamos o aluguel de um endereço virtual que terá um custo mensal a partir de R\$ 70,00.',
        'label': 'tipo_de_endereco',
        'answer': [
          {
            'label': 'Quero utilizar o endereço virtual (coworking)',
            'response': '',
            'value': 'VIRTUAL',
            'next': 'question_32'
          },
          {
            'label': 'Quero utilizar o endereço comercial ou outro endereço',
            'response': '',
            'value': 'OUTRO',
            'next': 'question_30'
          }
        ]
      },
      {
        'id': 'question_33_2',
        'title': 'Capa do IPTU',
        'kind': 'file',
        'description': 'Precisamos que você nos encaminhe a capa do IPTU do endereço que você deseja utilizar.',
        'label': 'url_iptu_1',
        'answer': [
          {'label': 'iptu', 'response': '', 'value': '', 'next': 'question_36'}
        ]
      },
      {
        'id': 'question_40',
        'title': 'O Imóvel é alugado?',
        'kind': 'multiple_choice',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_36'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'question_36'}
        ]
      },
      {
        'id': 'question_41',
        'title': 'Possui comprovante de endereço de água ou luz em seu nome?',
        'kind': 'multiple_choice',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Sim', 'response': '', 'value': 'SIM', 'next': 'question_28_3'},
          {'label': 'Não', 'response': '', 'value': 'NAO', 'next': 'question_42'}
        ]
      },
      {
        'id': 'question_42',
        'title': 'Ótimo! Em breve nossa equipe irá entrar em com você enviando o formulário de Declaração de Endereço.',
        'kind': 'multiple_choice',
        'description': '',
        'label': '',
        'answer': [
          {'label': 'Ok!', 'response': '', 'value': '', 'next': 'question_29_4'}
        ]
      },
      {
        'id': 'question_35_2',
        'title': 'Qual o número do IPTU?',
        'kind': 'number',
        'description': 'Apenas números',
        'label': 'form_iptu',
        'answer': [
          {'label': '', 'response': '', 'value': '', 'next': 'question_33_2'}
        ]
      }
    ]
  };
}
