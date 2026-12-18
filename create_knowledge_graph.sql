-- Create the knowledge graph. Change LLM settings and profiles according your requirements. 

-- execute DBMS_AI_GRAPHRAG.DROP_KNOWLEDGE_GRAPH('MUSIQUE_KG'); 
BEGIN
  DBMS_AI_GRAPHRAG.CREATE_KNOWLEDGE_GRAPH(
    kg_name       => 'MUSIQUE_KG',
    source_name   => 'MUSIQUE_MINILM_DEMO',
    source_column => 'TEXT',
    graph_type    => 'NON_TEXTUAL',
    dml_maintenance      => false,
    model_failure_policy => 'ABORT',
    resume               => false,
    params        => JSON('{
      "chunk_params": {
        "by": "characters",
        "max": "4000",
        "normalize": "none",
        "split": "none"
      },
      "llm_generate_params": {
        "provider": "cohere",
        "credential_name": "COHERE_CRED",
        "url": "https://api.cohere.ai/v1/chat",
        "model": "command-a-03-2025",
        "temperature": 0
      },
      "llm_request_params": {
         "max_concurrent_requests": 1, 
         "rate_per_minute": 30
      },
      "embedding_params": {
        "provider": "database",
        "model": "MINILM_L12_V2",
        "batch_size":16
      },
    }')
  );
END;
/

