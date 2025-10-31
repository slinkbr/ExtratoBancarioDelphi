# Extrato Bancário (Delphi 10.3 + Firebird 3.0)

Projeto de teste técnico com:
- **SOLID**: SRP (TTransaction / TTransactionRepository) e DIP (Form depende de ITransactionRepository)
- **Padrões**: Strategy (Crédito/Débito) + Facade (ExtratoFacade)
- **Estrutura de dados**: Lista Encadeada para gerenciar transações em memória
- **Banco**: Firebird 3.0 via FireDAC (native), tabela `TRANSACTIONS`

## Requisitos
- Delphi 10.3 (Rio) VCL
- Firebird 3.0 instalado (serviço)
- FireDAC com driver FB habilitado

## Configuração do banco
1. Crie a pasta `data` na raiz do projeto se ainda não existir.
2. Execute o script: `database\create_database.sql` usando `isql`.
   ```bat
   isql -user sysdba -password masterkey -i database\create_database.sql
   ```
   Isso criará o arquivo `.\data\extrato.fdb` e a tabela necessária.
3. Abra o projeto no Delphi e compile. A conexão está em `Infra\uDM.pas` (TFDConnection com `DriverID=FB`). Ajuste o caminho se necessário.

## Como usar
- Informe o **valor**, **tipo** (Crédito/Débito) e **descrição**, clique em **Adicionar**.
- Selecione um item e use **Editar** ou **Remover**.
- A lista mostra data, tipo, valor e saldo acumulado (calculado via Strategy).
- Todas as operações persistem em Firebird e a lista encadeada é sincronizada.

## Onde estão as implementações
- `Model\uTransaction.pas` → entidade e interface (`ITransaction`).
- `Infra\uLinkedList.pas` → lista encadeada (add/remove/find/list).
- `Infra\uStrategy.pas` → `IOperationStrategy`, `TCreditStrategy`, `TDebitStrategy`.
- `Infra\uRepository.pas` → `ITransactionRepository` (DIP) + persistência Firebird (FireDAC).
- `Infra\uFacade.pas` → `TExtratoFacade` centraliza regras e expõe API simples para o formulário (SRP no form).
- `Forms\uMain.pas/.dfm` → GUI usando apenas componentes nativos.