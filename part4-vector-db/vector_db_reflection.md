\## Vector DB Use Case



A traditional keyword-based search would not be enough for this problem. Contracts are long and written in complex legal language.
The same idea can be expressed in different ways. For example, “termination clauses” might not appear as exact words in the document.
A keyword search would miss relevant sections if the wording is different.



Vector databases solve this by using embeddings. Instead of matching exact words, they capture the meaning of the text.
The system converts both the contract and the user’s question into vectors.
Then it finds sections that are semantically similar, even if the wording is different.



This makes the search more flexible and accurate. Lawyers can ask questions in plain English and still get relevant results.

In this system, the vector database stores embeddings of contract chunks and allows fast similarity search.
It helps retrieve the most relevant parts of large documents efficiently.

