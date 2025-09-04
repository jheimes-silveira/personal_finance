# Personal Finance - Aplicativo de Finanças Pessoais

## Sobre o Projeto
Este é um aplicativo de finanças pessoais desenvolvido em Flutter, utilizando Clean Architecture como base arquitetural. O projeto foi estruturado de forma modular para facilitar a manutenção e expansão futura.

## Arquitetura

### Clean Architecture
O projeto segue os princípios da Clean Architecture, dividida em três camadas principais:

#### 1. Presentation Layer (UI)
- **Widgets**: Componentes visuais reutilizáveis
- **Pages**: Telas do aplicativo
- **Controllers**: Gerenciamento de estado e lógica de apresentação
- **Blocs**: Gerenciamento de estado usando BLoC pattern

#### 2. Domain Layer
- **Entities**: Objetos de negócio
- **Repositories**: Interfaces para acesso a dados
- **Use Cases**: Casos de uso da aplicação
- **Value Objects**: Objetos de valor imutáveis

#### 3. Data Layer
- **Repositories**: Implementações concretas dos repositórios
- **Data Sources**: Fontes de dados (local e remoto)
- **Models**: Modelos de dados
- **Mappers**: Conversores entre modelos e entidades

### Estrutura de Módulos
O projeto está organizado em módulos independentes:

```
lib/
├── core/                 # Funcionalidades compartilhadas
│   ├── config/          # Configurações do app
│   ├── error/           # Tratamento de erros
│   ├── network/         # Configuração de rede
│   └── utils/           # Utilitários
│
├── modules/             # Módulos da aplicação
│   ├── auth/           # Módulo de autenticação
│   ├── transactions/   # Módulo de transações
│   ├── dashboard/      # Módulo do dashboard
│   └── settings/       # Módulo de configurações
│
└── main.dart           # Ponto de entrada da aplicação
```

## Padrões e Convenções

### Nomenclatura
- Arquivos: snake_case (ex: `transaction_repository.dart`)
- Classes: PascalCase (ex: `TransactionRepository`)
- Variáveis e funções: camelCase (ex: `getTransaction`)

### Organização de Código
- Cada módulo deve ser independente
- Dependências devem apontar para dentro (regra de dependência)
- Interfaces devem ser definidas na camada de domínio
- Implementações concretas devem estar na camada de dados

## Tecnologias Principais
- Flutter
- BLoC para gerenciamento de estado
- GetIt para injeção de dependência
- Hive para armazenamento local
- Dio para requisições HTTP

## Como Começar
1. Clone o repositório
2. Execute `flutter pub get`
3. Execute `flutter run`

## Contribuição
Para contribuir com o projeto:
1. Crie uma branch para sua feature
2. Siga os padrões de código estabelecidos
3. Faça commit das alterações
4. Crie um Pull Request

## Licença
Este projeto está sob a licença MIT.
