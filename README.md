# GraphRAG in Oracle AI Database — DBMS_AI_GRAPHRAG Demo

This is a small GraphRAG demo for Oracle AI Database 26ai using the PL/SQL package `DBMS_AI_GRAPHRAG`. The demo shows why plain vector retrieval can miss facts that are spread across passages, and how GraphRAG finds them.

The package provides PL/SQL APIs to create, query and manage knowledge graphs:

* **Graph creation** (`CREATE_KNOWLEDGE_GRAPH`) processes text from a table or view, extracts entities and relationships, and prepares graph and vector data for retrieval.
* **Query** (`QUERY_KNOWLEDGE_GRAPH`) retrieves relevant chunks and graph components using `VECTOR`, `GRAPH` or `HYBRID` search, and can return the context or generate an answer.
* **JSON parameters** configure options such as LLM generation, embeddings, chunking and retrieval.


The demo uses a table with short Wikipedia-style encyclopedia passages, one per row, each stored as a title followed by the text. The question it answers is: *"Where is the origin of the river that the Kraai River is a tributary of?"* Answering it requires two facts from two different passages.

For the full walkthrough, see the blog post [GraphRAG in Oracle AI Database: Connecting Facts Across Documents](https://blogs.oracle.com/coretec/graphrag-in-oracle-ai-database-connecting-facts-across-documents).

## Prerequisites

* Oracle AI Database 26ai and a user who can create tables and vector indexes.
* An LLM to extract entities and relationships. The scripts use Cohere (`command-a-03-2025`) through a database credential named `COHERE_CRED`. Create this credential first, or adapt the `llm_generate_params` in `create_knowledge_graph.sql` to your own provider.
* An ONNX embedding model loaded in the database under the name `MINILM_L12_V2` (the default name used by the scripts), with 384-dimensional output. `all-MiniLM-L12-v2` is a good fit. If you imported it under a different name, change the model name in the scripts.

## Running the demo

Run the scripts in this order using Database Actions SQL, SQL Developer for VSCode or SQLcl:

| # | Script | Purpose |
|---|--------|---------|
| 1 | `create_table.sql` | Creates the table `MUSIQUE_MINILM_DEMO` |
| 2 | `insert_rows.sql` | Loads the 100 passages |
| 3 | `create_knowledge_graph.sql` | Creates the knowledge graph `MUSIQUE_KG` |
| 4 | `status_knowledge_graph.sql` | Checks that the graph is `READY` |
| 5 | `vector_answer_json.sql` | `VECTOR` search, raw JSON result |
| 6 | `vector_answer_relational.sql` | `VECTOR` search, answer and passage IDs as columns |
| 7 | `graph_answer_relational.sql` | `GRAPH` search, answer and passage IDs as columns |
| 8 | `hybrid_answer_relational.sql` | `HYBRID` search, answer and passage IDs as columns |

Graph creation calls can take a while. The demo limits it to one concurrent request (`max_concurrent_requests`) and 30 requests per minute. Higher values make it faster.

The SQL notebook `graphrag.sqlnb` contains the same steps in one file. Use it with SQL Developer for VSCode.

To remove the graph and run again, use `DBMS_AI_GRAPHRAG.DROP_KNOWLEDGE_GRAPH('MUSIQUE_KG');`.


## Expected result

Both searches retrieve five chunks (`topk_chunks` = 5).

| Search type | Result |
|---|---|
| `VECTOR` | Identifies the Orange River but cannot give its source (passages 15, 6, 5, 17, 14) |
| `GRAPH` | Gives the Orange River's source in the Maloti Mountains, Lesotho (passages 15, 6, 14, 18, 5) |
| `HYBRID` | Returned the same answer as `GRAPH` in this test |

Results can vary slightly with the LLM and its version.

## Data

The data is a small subset of **MuSiQue** (Multihop Questions via Single-hop Question Composition), a question-answering benchmark from researchers at Stony Brook University and the Allen Institute for AI.

* [Code and data](https://github.com/stonybrooknlp/musique)
* [Paper (Trivedi et al., TACL 2022)](https://arxiv.org/abs/2108.00573)

## References

* [PL/SQL Package DBMS_AI_GRAPHRAG](https://docs.oracle.com/en/database/oracle/oracle-database/26/vecse/dbms_graphRAG.html)
* [Oracle AI Vector Search User's Guide: GraphRAG](https://docs.oracle.com/en/database/oracle/oracle-database/26/vecse/GraphRAG.html#GUID-52C55864-A005-4F4A-B324-F6F310F6AF05)
* [Embedding providers](https://docs.oracle.com/en/database/oracle/oracle-database/26/vecse/utl_to_embedding-and-utl_to_embeddings-dbms_vector_chain.html)
* [Supported provider endpoints](https://docs.oracle.com/en/database/oracle/oracle-database/26/vecse/supported-third-party-provider-operations-and-endpoints.html)
