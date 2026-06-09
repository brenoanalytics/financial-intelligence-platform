CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  customer_name VARCHAR(160) NOT NULL,
  document_number VARCHAR(32),
  segment VARCHAR(80),
  city VARCHAR(80),
  state_code CHAR(2)
);

CREATE TABLE receivables (
  receivable_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  source_name VARCHAR(80) NOT NULL,
  document_number VARCHAR(80),
  installment VARCHAR(20),
  due_date DATE NOT NULL,
  amount DECIMAL(14,2) NOT NULL,
  source_status VARCHAR(80),
  collection_status VARCHAR(80) DEFAULT 'Open',
  promise_date DATE,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE collection_notes (
  note_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL,
  receivable_id INTEGER,
  note_date TIMESTAMP NOT NULL,
  user_name VARCHAR(80) NOT NULL,
  note_type VARCHAR(80) NOT NULL,
  note_text TEXT NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (receivable_id) REFERENCES receivables(receivable_id)
);
