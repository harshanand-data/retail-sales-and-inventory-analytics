CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    supplier_name TEXT NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_no TEXT NOT NULL UNIQUE,
    product_description TEXT NOT NULL,
    product_division TEXT,
    product_category TEXT,
    product_subcategory TEXT,
    product_segment TEXT
);

CREATE TABLE stores (
    store_id INTEGER PRIMARY KEY AUTOINCREMENT,
    store_name TEXT NOT NULL UNIQUE,
    store_type TEXT
);

CREATE TABLE sales_channels (
    channel_id INTEGER PRIMARY KEY AUTOINCREMENT,
    channel_name TEXT NOT NULL UNIQUE
);
CREATE TABLE sales (
    sales_id INTEGER PRIMARY KEY AUTOINCREMENT,
    transaction_date TEXT NOT NULL,
    sales_type TEXT,
    is_return INTEGER NOT NULL DEFAULT 0
        CHECK (is_return IN (0, 1)),
    return_reason TEXT,

    supplier_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    store_id INTEGER NOT NULL,
    channel_id INTEGER NOT NULL,

    qty_sold INTEGER NOT NULL,
    sales_amount REAL NOT NULL,
    cogs REAL NOT NULL,
    number_of_transactions INTEGER NOT NULL,

    FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    FOREIGN KEY (store_id)
        REFERENCES stores(store_id),

    FOREIGN KEY (channel_id)
        REFERENCES sales_channels(channel_id),

    CHECK (number_of_transactions >= 0)
);
CREATE TABLE inventory (
    inventory_id INTEGER PRIMARY KEY AUTOINCREMENT,
    start_date TEXT NOT NULL,
    end_date TEXT NOT NULL,
    stock_status TEXT,

    supplier_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    store_id INTEGER NOT NULL,
    channel_id INTEGER NOT NULL,

    qty_on_hand INTEGER NOT NULL,
    stocks_selling_amount REAL NOT NULL,
    cost_of_stocks REAL NOT NULL,
    stock_unit_selling_price REAL NOT NULL,
    stock_unit_cost_price REAL NOT NULL,

    FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    FOREIGN KEY (store_id)
        REFERENCES stores(store_id),

    FOREIGN KEY (channel_id)
        REFERENCES sales_channels(channel_id),

    CHECK (end_date >= start_date)
);
