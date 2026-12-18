-- Check the status of the knowledge graph.

select json_value(
         DBMS_AI_GRAPHRAG.GET_KNOWLEDGE_GRAPH_STATUS('MUSIQUE_KG'),
         '$.kg_status'
       ) as kg_status
from   dual;

