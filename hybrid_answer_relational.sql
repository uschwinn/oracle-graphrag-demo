-- Result in relational format
-- Let's try vector search with SEARCH_TYPE HYBRID.

select j.passage_ids, answer
from json_table(
       DBMS_AI_GRAPHRAG.QUERY_KNOWLEDGE_GRAPH(
         kg_name         => 'MUSIQUE_KG',
         query           => q'~Where is the origin of the river that Kraai River is a tributary of?~',
         search_type     => 'HYBRID',
         generate_answer => true,
         params          => json('{"topk_chunks":5}')
       ),
       '$'
       columns (
         answer      varchar2(4000)                        path '$.answer',
         passage_ids varchar2(200) format json with wrapper path '$.chunks[*].source.source_key.ID'
       )
     ) j;