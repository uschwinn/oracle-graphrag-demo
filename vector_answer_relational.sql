-- Result in relational format
-- Let's try vector search with SEARCH_TYPE VECTOR.

select j.passage_ids, j.answer
from json_table(
       dbms_ai_graphrag.query_knowledge_graph(
         kg_name         => 'MUSIQUE_KG',
         query           => q'~Where does the river that the Kraai River flows into begin?~',
         search_type     => 'VECTOR',
         generate_answer => true,
         params          => json('{"topk_chunks":5,"n_hops":3}')
       ),
       '$'
       columns (
         answer      varchar2(4000)                        path '$.answer',
         passage_ids varchar2(200) format json with wrapper path '$.chunks[*].source.source_key.ID'
       )
     ) j;