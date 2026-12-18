-- Ask the question: Where is the origin of the river that Kraai River is a tributary of? Receive the result in JSON. 
-- Let's try vector search with SEARCH_TYPE VECTOR.

select json_serialize(dbms_ai_graphrag.query_knowledge_graph(
             kg_name         => 'MUSIQUE_KG',
             query           => q'~Where is the origin of the river that Kraai River is a tributary of?~',
             search_type     => 'VECTOR',
             generate_answer => true
             ,params          => json('{"topk_chunks":5}')
             )
pretty) as result
