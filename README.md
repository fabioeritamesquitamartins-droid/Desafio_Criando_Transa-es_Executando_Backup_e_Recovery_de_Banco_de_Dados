# Desafio DIO - Criando Transações, Executando Backup e Recovery de Banco de Dados

Repositório referente ao desafio do bootcamp de banco de dados da [DIO](https://www.dio.me/). 

O objetivo do projeto é demonstrar na prática o uso de transações ACID, triggers de auditoria e rotinas de backup/recovery em MySQL.

### **Autor**

**Nome:** Fábio da Silva Martins  
**LinkedIn:** [linkedin.com/in/fabio-da-silva-martins-0171711b4](https://www.linkedin.com/in/fabio-da-silva-martins-0171711b4)  
**GitHub:** [github.com/fabioeritamesquitamartins-droid](https://github.com/fabioeritamesquitamartins-droid)

---

### **Tecnologias Utilizadas**

- **MySQL 8.0**
- **MySQL Workbench**
- **mysqldump** para backup lógico
- **DBeaver** como cliente SQL alternativo

---

### **Bancos de Dados do Desafio**

O desafio foi dividido em dois schemas distintos:

| Schema | Objetivo |
| --- | --- |
| `ecommerce_dio` | Implementação completa: Procedures, Transações, Triggers, Backup e Recovery |
| `company` | Apenas Backup Lógico |

---

### **Estrutura do Repositório**

- `/backup/`
    - `company_backup.sql`
    - `ecommerce_dio_backup.sql`
- `/prints company/`
    - `01_mysqldump_company.png`
- `/prints ecommerce_dio/`
    - `02_procedure_criada.png`
    - `04_mysqldump.png`
    - `06_drop_database.png`
    - `08_restore.png`
    - `09_depois_do_restore.png`
    - `11_procedure_rollback_erro.png`
    - `12_estoque_100.png`
    - `13_trigger_log.png`
- `README.md`


---

### **PARTE 1: E-commerce - Transações, Trigger e Recovery**

#### **1. Procedure com Transação e Controle de Erro**

Foi criada a procedure `processar_pedido` para simular uma venda. A procedure implementa os 4 pilares de uma transação ACID:

1.  **`START TRANSACTION`**: Inicia a transação.
2.  **`DECLARE HANDLER FOR SQLEXCEPTION`**: Em caso de erro, executa `ROLLBACK` e retorna uma mensagem customizada.
3.  **`COMMIT`**: Confirma todas as operações se não houver erros.
4.  **Controle de Estoque**: Verifica se há saldo antes de dar baixa.

**Evidência:**
- `02_procedure_criada.png`: Criação da procedure no banco.
- `11_procedure_rollback_erro.png`: Execução com estoque insuficiente. O `HANDLER` capturou o erro e executou `ROLLBACK`, mantendo a integridade dos dados.
- `12_estoque_100.png`: Comprovação de que o estoque não foi alterado após o `ROLLBACK`.

#### **2. Trigger de Auditoria**

Para auditar alterações de estoque, foi criado um trigger `AFTER UPDATE` na tabela `produto`.

```sql
CREATE TRIGGER trg_audita_estoque 
AFTER UPDATE ON produto
FOR EACH ROW
BEGIN
    IF OLD.qtd_estoque <> NEW.qtd_estoque THEN
        INSERT INTO log_estoque (...) VALUES (...);
    END IF;
END

Evidência:

13_trigger_log.png: Mostra a tabela log_estoque registrando automaticamente a alteração do produto id=2 de 100 para 97 unidades.
3. Backup e Recovery
Foi executado um backup lógico completo do schema ecommerce_dio e testado o processo de recovery.

Passos executados:

Backup: mysqldump gerando o arquivo ecommerce_dio_backup.sql. 04_mysqldump.png
Desastre Simulado: DROP DATABASE ecommerce_dio. 06_drop_database.png
Restore: Importação do arquivo .sql para recriar o banco. 08_restore.png
Validação: SELECT nas tabelas após o restore para provar que os dados voltaram. 09_depois_do_restore.png
PARTE 2: Company - Backup Lógico
Para o schema company, o requisito era apenas a geração do backup lógico.

Evidência:

prints company/01_mysqldump_company.png: Execução do mysqldump no schema company.
backup/company_backup.sql: Arquivo de backup gerado.

Como Executar o Projeto
Clone o repositório:

    git clone https://github.com/fabioeritamesquitamartins-droid/nome-do-repositorio.git

Restaure os bancos:
No MySQL Workbench, vá em Server > Data Import e importe os arquivos da pasta /backup:
company_backup.sql
ecommerce_dio_backup.sql
Teste a procedure de transação:

    USE ecommerce_dio;
    CALL processar_pedido(1, 2, 5); -- Cliente 1, Produto 2, 5 unidades

Para testar o ROLLBACK, tente comprar mais do que o estoque disponível.

Teste o Trigger:

    UPDATE produto SET qtd_estoque = 50 WHERE id_produto = 2;
    SELECT * FROM log_estoque;

Conclusão
Todos os requisitos do desafio foram cumpridos. O projeto demonstra com sucesso:

Implementação de transações com COMMIT e ROLLBACK para garantir atomicidade.
Uso de TRIGGERS para automação e auditoria de dados.
Execução de rotinas de BACKUP e RECOVERY para garantir a segurança e disponibilidade dos dados.

