\## Vector DB Use Case



A traditional keyword-based database search would not be sufficient for searching large legal contracts using natural language questions. Keyword search works by matching exact words, which means it may fail if the document uses different wording. For example, a lawyer might search for "termination clauses," but the contract could use terms like "contract ending conditions," leading to missed results.



Vector databases solve this problem by enabling semantic search, which understands the meaning of the text rather than just matching keywords. In this approach, both the contract content and the user’s query are converted into embeddings (numerical representations of meaning). These embeddings allow the system to find relevant sections even if the wording is different.



In this system, long contracts would be split into smaller sections, and embeddings would be generated for each part. These would be stored in a vector database. When a lawyer asks a question, the system converts the query into an embedding and compares it with stored embeddings using similarity measures like cosine similarity. The most relevant sections are then retrieved.



Therefore, a vector database plays a crucial role in enabling accurate, context-aware search, making it far more effective than traditional keyword-based search for legal document analysis.

