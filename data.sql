------------------------------------------------------------
-- OPTIONAL: CLEAR EXISTING DATA (if any)
------------------------------------------------------------
-- Uncomment these if you've already inserted other mock data.
TRUNCATE TABLE erp_approval_actions;
TRUNCATE TABLE erp_approval_requests;
TRUNCATE TABLE erp_budgets;
TRUNCATE TABLE erp_payments;
TRUNCATE TABLE erp_invoice_lines;
TRUNCATE TABLE erp_invoices;
TRUNCATE TABLE erp_goods_receipts;
TRUNCATE TABLE erp_purchase_order_lines;
TRUNCATE TABLE erp_purchase_orders;
TRUNCATE TABLE erp_contract_attachments;
TRUNCATE TABLE erp_contract_lines;
TRUNCATE TABLE erp_contracts;
TRUNCATE TABLE erp_facility_inventory;
TRUNCATE TABLE erp_facilities;
TRUNCATE TABLE erp_vendor_payment_details;
TRUNCATE TABLE erp_vendor_contacts;
TRUNCATE TABLE erp_vendors;
TRUNCATE TABLE erp_products;
TRUNCATE TABLE erp_currencies;
TRUNCATE TABLE erp_uom;
TRUNCATE TABLE erp_cost_centres;
TRUNCATE TABLE erp_gl_accounts;
TRUNCATE TABLE erp_users;

------------------------------------------------------------
-- DUMMY DATA FOR ERP SCHEMA (Oracle + Singtel/SIA/Zoom/Toyota)
------------------------------------------------------------

------------------------------------------------------------
-- 1. MASTER DATA: USERS, UOM, CURRENCIES
------------------------------------------------------------

/* USERS – Oracle SG employees */
INSERT INTO erp_users (user_id, username, full_name, email, role_code, status, created_at) VALUES
(1, 'sg.proc.mgr', 'Grace Tan',   'grace.tan@oracle.com',  'PROC_MANAGER', 'ACTIVE',
    SYSTIMESTAMP - NUMTODSINTERVAL(180, 'DAY'));

INSERT INTO erp_users (user_id, username, full_name, email, role_code, status, created_at) VALUES
(2, 'sg.buyer01',  'Jason Lim',   'jason.lim@oracle.com',  'BUYER',        'ACTIVE',
    SYSTIMESTAMP - NUMTODSINTERVAL(120, 'DAY'));

INSERT INTO erp_users (user_id, username, full_name, email, role_code, status, created_at) VALUES
(3, 'sg.fin.mgr',  'Mei Chen',    'mei.chen@oracle.com',   'FIN_MANAGER',  'ACTIVE',
    SYSTIMESTAMP - NUMTODSINTERVAL(90, 'DAY'));

/* UOM */
INSERT INTO erp_uom (uom_code, uom_name, description) VALUES ('EA',   'Each',          'Single licence/subscription');
INSERT INTO erp_uom (uom_code, uom_name, description) VALUES ('HOUR', 'Hour',          'Compute hours');
INSERT INTO erp_uom (uom_code, uom_name, description) VALUES ('GB',   'Gigabyte',      'Storage capacity');
INSERT INTO erp_uom (uom_code, uom_name, description) VALUES ('BOX',  'Box',           'Package/bundle');

/* CURRENCIES */
INSERT INTO erp_currencies (currency_code, currency_name, symbol)
VALUES ('SGD', 'Singapore Dollar', 'S$');

INSERT INTO erp_currencies (currency_code, currency_name, symbol)
VALUES ('USD', 'US Dollar', '$');

------------------------------------------------------------
-- 2. GL ACCOUNTS, COST CENTRES, BUDGETS
------------------------------------------------------------

/* GL ACCOUNTS */
INSERT INTO erp_gl_accounts (gl_account_id, account_code, account_name, account_type, status)
VALUES (1, '6100-OCI-CLOUD', 'OCI Cloud Infrastructure Spend', 'EXPENSE',   'ACTIVE');

INSERT INTO erp_gl_accounts (gl_account_id, account_code, account_name, account_type, status)
VALUES (2, '6101-FUS-ERP',   'Oracle Fusion ERP Subscriptions','EXPENSE',   'ACTIVE');

INSERT INTO erp_gl_accounts (gl_account_id, account_code, account_name, account_type, status)
VALUES (3, '2100-AP-TRD',    'Trade Payables',                 'LIABILITY', 'ACTIVE');

/* COST CENTRES */
INSERT INTO erp_cost_centres (cost_centre_id, cost_centre_code, cost_centre_name, status)
VALUES (1, 'SG-IT',  'Oracle SG – IT',      'ACTIVE');

INSERT INTO erp_cost_centres (cost_centre_id, cost_centre_code, cost_centre_name, status)
VALUES (2, 'SG-FIN', 'Oracle SG – Finance', 'ACTIVE');

/* BUDGETS – 2025 */
INSERT INTO erp_budgets (budget_id, fiscal_year, cost_centre_id, gl_account_id, amount, created_by)
VALUES (1, 2025, 1, 1, 300000.00, 1);  -- OCI spend

INSERT INTO erp_budgets (budget_id, fiscal_year, cost_centre_id, gl_account_id, amount, created_by)
VALUES (2, 2025, 1, 2, 200000.00, 1);  -- Fusion ERP

------------------------------------------------------------
-- 3. VENDORS (Singtel, SIA, Zoom, Toyota) & CONTACTS & PAYMENTS
------------------------------------------------------------

/* VENDORS */
INSERT INTO erp_vendors (
  vendor_id, vendor_code, vendor_name, tax_id, email, phone, address, status, created_at
) VALUES (
  1, 'VEND-SINGTEL',
  'Singapore Telecommunications Limited',
  '199201624D',
  'enterprise.ap@singtel.com',
  '+65-6838-3388',
  '31 Exeter Road, Comcentre, Singapore 239732',
  'ACTIVE',
  SYSTIMESTAMP - NUMTODSINTERVAL(100, 'DAY')
);

INSERT INTO erp_vendors (
  vendor_id, vendor_code, vendor_name, tax_id, email, phone, address, status, created_at
) VALUES (
  2, 'VEND-SIA',
  'Singapore Airlines Limited',
  '197200078R',
  'corporatesales@singaporeair.com.sg',
  '+65-6223-8888',
  '25 Airline Road, Airline House, Singapore 819829',
  'ACTIVE',
  SYSTIMESTAMP - NUMTODSINTERVAL(90, 'DAY')
);

/* Public Oracle customers as vendors in this mock system */
INSERT INTO erp_vendors (
  vendor_id, vendor_code, vendor_name, tax_id, email, phone, address, status, created_at
) VALUES (
  3, 'VEND-ZOOM',
  'Zoom Video Communications, Inc.',
  'XX-0000000',
  'apac-ap@zoom.us',
  '+1-888-799-9666',
  '55 Almaden Blvd, 6th Floor, San Jose, CA 95113, USA',
  'ACTIVE',
  SYSTIMESTAMP - NUMTODSINTERVAL(80, 'DAY')
);

INSERT INTO erp_vendors (
  vendor_id, vendor_code, vendor_name, tax_id, email, phone, address, status, created_at
) VALUES (
  4, 'VEND-TOYOTA',
  'Toyota Motor Corporation',
  'JP-1234567',
  'oracle.procurement@toyota.co.jp',
  '+81-565-28-2121',
  '1 Toyota-cho, Toyota City, Aichi 471-8571, Japan',
  'ACTIVE',
  SYSTIMESTAMP - NUMTODSINTERVAL(70, 'DAY')
);

/* VENDOR CONTACTS */
INSERT INTO erp_vendor_contacts (
  contact_id, vendor_id, contact_name, email, phone, role_code
) VALUES (
  1, 1, 'Adrian Koh', 'adrian.koh@singtel.com', '+65-9000-1001', 'ACCOUNT_MANAGER'
);

INSERT INTO erp_vendor_contacts (
  contact_id, vendor_id, contact_name, email, phone, role_code
) VALUES (
  2, 2, 'Lim Wei Ling', 'wei.ling_lim@singaporeair.com.sg', '+65-9000-2002', 'CORP_SALES'
);

INSERT INTO erp_vendor_contacts (
  contact_id, vendor_id, contact_name, email, phone, role_code
) VALUES (
  3, 3, 'Priya Patel', 'priya.patel@zoom.us', '+1-415-555-3003', 'PARTNER_MANAGER'
);

INSERT INTO erp_vendor_contacts (
  contact_id, vendor_id, contact_name, email, phone, role_code
) VALUES (
  4, 4, 'Hiroshi Sato', 'hiroshi.sato@toyota.co.jp', '+81-90-5555-4004', 'PROCUREMENT'
);

/* VENDOR PAYMENT DETAILS */
INSERT INTO erp_vendor_payment_details (
  payment_detail_id, vendor_id, bank_name, bank_account_no,
  bank_swift_code, payment_terms, currency_code, is_primary
) VALUES (
  1, 1,
  'DBS Bank Ltd', '001-234567-0', 'DBSSSGSG',
  'NET 30', 'SGD', 'Y'
);

INSERT INTO erp_vendor_payment_details (
  payment_detail_id, vendor_id, bank_name, bank_account_no,
  bank_swift_code, payment_terms, currency_code, is_primary
) VALUES (
  2, 2,
  'OCBC Bank', '512-888888-1', 'OCBCSGSG',
  'NET 30', 'SGD', 'Y'
);

INSERT INTO erp_vendor_payment_details (
  payment_detail_id, vendor_id, bank_name, bank_account_no,
  bank_swift_code, payment_terms, currency_code, is_primary
) VALUES (
  3, 3,
  'Citibank NA', '800-123456-9', 'CITISGSG',
  'NET 30', 'USD', 'Y'
);

INSERT INTO erp_vendor_payment_details (
  payment_detail_id, vendor_id, bank_name, bank_account_no,
  bank_swift_code, payment_terms, currency_code, is_primary
) VALUES (
  4, 4,
  'Mizuho Bank', '123-4567890', 'MHCBJPJT',
  'NET 45', 'USD', 'Y'
);

------------------------------------------------------------
-- 4. PRODUCTS – Oracle products
------------------------------------------------------------

INSERT INTO erp_products (
  product_id, product_code, product_name, description, uom_code, status, created_at
) VALUES (
  1, 'ORA-OCI-COMPUTE',
  'Oracle Cloud Infrastructure – Compute Capacity',
  'OCI compute instances (standard shape) billed per hour.',
  'HOUR', 'ACTIVE', SYSTIMESTAMP - NUMTODSINTERVAL(60, 'DAY')
);

INSERT INTO erp_products (
  product_id, product_code, product_name, description, uom_code, status, created_at
) VALUES (
  2, 'ORA-ADB-SHARED',
  'Oracle Autonomous Database – Shared',
  'Autonomous Database shared infrastructure, storage in GB.',
  'GB', 'ACTIVE', SYSTIMESTAMP - NUMTODSINTERVAL(60, 'DAY')
);

INSERT INTO erp_products (
  product_id, product_code, product_name, description, uom_code, status, created_at
) VALUES (
  3, 'ORA-FUS-ERP-CLOUD',
  'Oracle Fusion Cloud ERP Subscription',
  'SaaS subscription for Oracle Fusion Cloud ERP (per user).',
  'EA', 'ACTIVE', SYSTIMESTAMP - NUMTODSINTERVAL(30, 'DAY')
);

INSERT INTO erp_products (
  product_id, product_code, product_name, description, uom_code, status, created_at
) VALUES (
  4, 'ORA-OCI-OBJECT',
  'Oracle Cloud Object Storage',
  'OCI Object Storage capacity in GB.',
  'GB', 'ACTIVE', SYSTIMESTAMP - NUMTODSINTERVAL(30, 'DAY')
);

------------------------------------------------------------
-- 5. FACILITIES & INVENTORY
------------------------------------------------------------

INSERT INTO erp_facilities (
  facility_id, facility_code, facility_name, address, facility_type, status
) VALUES (
  1, 'SG-HQ-GALAXIS',
  'Oracle Singapore HQ – Galaxis',
  '1 Fusionopolis Place, #17-10 Galaxis, Singapore 138522',
  'OFFICE', 'ACTIVE'
);

INSERT INTO erp_facilities (
  facility_id, facility_code, facility_name, address, facility_type, status
) VALUES (
  2, 'SG-DC-01',
  'Oracle Singapore – OCI Lab',
  'Jalan Buroh Data Centre Park, Singapore',
  'LAB', 'ACTIVE'
);

/* INVENTORY */
INSERT INTO erp_facility_inventory (
  facility_id, product_id, on_hand_qty, reserved_qty, reorder_point, status, last_updated
) VALUES (
  2, 1, 10000, 2000, 3000, 'HEALTHY', SYSTIMESTAMP - NUMTODSINTERVAL(5, 'DAY')
);

INSERT INTO erp_facility_inventory (
  facility_id, product_id, on_hand_qty, reserved_qty, reorder_point, status, last_updated
) VALUES (
  2, 2, 50000, 10000, 15000, 'HEALTHY', SYSTIMESTAMP - NUMTODSINTERVAL(5, 'DAY')
);

INSERT INTO erp_facility_inventory (
  facility_id, product_id, on_hand_qty, reserved_qty, reorder_point, status, last_updated
) VALUES (
  1, 3, 200, 50, 50, 'HEALTHY', SYSTIMESTAMP - NUMTODSINTERVAL(5, 'DAY')
);

------------------------------------------------------------
-- 6. CONTRACTS (Oracle SG with Singtel & Zoom) + LINES + ATTACHMENTS
------------------------------------------------------------

/* CONTRACTS */
INSERT INTO erp_contracts (
  contract_id, contract_number, vendor_id, facility_id,
  start_date, end_date, total_value, status, created_by, created_at
) VALUES (
  1, 'C-2025-SINGTEL-OCI-NET',
  1, 1,
  DATE '2025-01-01', DATE '2027-12-31',
  480000.00,
  'ACTIVE',
  1, SYSTIMESTAMP - NUMTODSINTERVAL(90, 'DAY')
);

INSERT INTO erp_contracts (
  contract_id, contract_number, vendor_id, facility_id,
  start_date, end_date, total_value, status, created_by, created_at
) VALUES (
  2, 'C-2025-ZOOM-OCI-CREDITS',
  3, 2,
  DATE '2025-02-01', DATE '2025-12-31',
  150000.00,
  'ACTIVE',
  1, SYSTIMESTAMP - NUMTODSINTERVAL(60, 'DAY')
);

/* CONTRACT LINES */
INSERT INTO erp_contract_lines (
  contract_line_id, contract_id, line_no, product_id,
  description, uom_code, unit_price, min_qty, max_qty
) VALUES (
  1, 1, 1, 1,
  'OCI compute capacity to be used over Singtel network connectivity.',
  'HOUR', 0.10, 1000, 50000
);

INSERT INTO erp_contract_lines (
  contract_line_id, contract_id, line_no, product_id,
  description, uom_code, unit_price, min_qty, max_qty
) VALUES (
  2, 2, 1, 2,
  'Autonomous Database shared storage for lab environments.',
  'GB', 0.15, 5000, 50000
);

/* CONTRACT ATTACHMENTS */
INSERT INTO erp_contract_attachments (
  attachment_id, contract_id, file_name, file_type, file_url, uploaded_by, uploaded_at
) VALUES (
  1, 1,
  'Oracle-Singtel-OCI-Network-Framework.pdf', 'application/pdf',
  'https://contracts.oracle.internal/docs/Oracle-Singtel-OCI-Network-Framework.pdf',
  1, SYSTIMESTAMP - NUMTODSINTERVAL(80, 'DAY')
);

INSERT INTO erp_contract_attachments (
  attachment_id, contract_id, file_name, file_type, file_url, uploaded_by, uploaded_at
) VALUES (
  2, 2,
  'Oracle-Zoom-OCI-Credits-2025.pdf', 'application/pdf',
  'https://contracts.oracle.internal/docs/Oracle-Zoom-OCI-Credits-2025.pdf',
  1, SYSTIMESTAMP - NUMTODSINTERVAL(50, 'DAY')
);

------------------------------------------------------------
-- 7. PURCHASE ORDERS, PO LINES, GOODS RECEIPTS
------------------------------------------------------------

/* PURCHASE ORDERS */
INSERT INTO erp_purchase_orders (
  po_id, po_number, vendor_id, facility_id, contract_id,
  order_date, required_date, status, currency_code,
  total_amount, created_by, created_at
) VALUES (
  1, 'PO-2025-0001',
  1, 1, 1,
  DATE '2025-03-01', DATE '2025-03-31',
  'APPROVED', 'SGD',
  100000.00,
  2, SYSTIMESTAMP - NUMTODSINTERVAL(45, 'DAY')
);

INSERT INTO erp_purchase_orders (
  po_id, po_number, vendor_id, facility_id, contract_id,
  order_date, required_date, status, currency_code,
  total_amount, created_by, created_at
) VALUES (
  2, 'PO-2025-0002',
  3, 2, 2,
  DATE '2025-04-01', DATE '2025-04-15',
  'APPROVED', 'USD',
  60000.00,
  2, SYSTIMESTAMP - NUMTODSINTERVAL(30, 'DAY')
);

/* PO LINES */
INSERT INTO erp_purchase_order_lines (
  po_line_id, po_id, line_no, product_id, uom_code,
  ordered_qty, unit_price, line_amount
) VALUES (
  1, 1, 1, 1,
  'HOUR', 1000000, 0.10, 100000.00
);

INSERT INTO erp_purchase_order_lines (
  po_line_id, po_id, line_no, product_id, uom_code,
  ordered_qty, unit_price, line_amount
) VALUES (
  2, 2, 1, 2,
  'GB', 400000, 0.15, 60000.00
);

/* GOODS RECEIPTS */
INSERT INTO erp_goods_receipts (
  receipt_id, po_line_id, facility_id,
  receipt_date, received_qty, status, created_by, created_at
) VALUES (
  1, 1, 1,
  DATE '2025-03-15', 500000, 'PARTIALLY_RECEIVED', 2, SYSTIMESTAMP - NUMTODSINTERVAL(35, 'DAY')
);

INSERT INTO erp_goods_receipts (
  receipt_id, po_line_id, facility_id,
  receipt_date, received_qty, status, created_by, created_at
) VALUES (
  2, 2, 2,
  DATE '2025-04-10', 400000, 'CLOSED', 2, SYSTIMESTAMP - NUMTODSINTERVAL(20, 'DAY')
);

------------------------------------------------------------
-- 8. INVOICES, INVOICE LINES
------------------------------------------------------------

/* INVOICES */
INSERT INTO erp_invoices (
  invoice_id, invoice_number, vendor_id, po_id,
  invoice_date, due_date, currency_code, total_amount,
  status, created_by, created_at
) VALUES (
  1, 'SINGTEL-INV-2025-0301', 1, 1,
  DATE '2025-03-20', DATE '2025-04-20',
  'SGD', 80000.00,
  'PENDING_APPROVAL', 2, SYSTIMESTAMP - NUMTODSINTERVAL(25, 'DAY')
);

INSERT INTO erp_invoices (
  invoice_id, invoice_number, vendor_id, po_id,
  invoice_date, due_date, currency_code, total_amount,
  status, created_by, created_at
) VALUES (
  2, 'ZOOM-INV-2025-0401', 3, 2,
  DATE '2025-04-12', DATE '2025-05-12',
  'USD', 60000.00,
  'PENDING_APPROVAL', 2, SYSTIMESTAMP - NUMTODSINTERVAL(18, 'DAY')
);

/* INVOICE LINES */
INSERT INTO erp_invoice_lines (
  invoice_line_id, invoice_id, line_no, po_line_id,
  description, quantity, unit_price, line_amount
) VALUES (
  1, 1, 1, 1,
  'OCI compute hours consumed via Singtel connectivity (partial drawdown).',
  800000, 0.10, 80000.00
);

INSERT INTO erp_invoice_lines (
  invoice_line_id, invoice_id, line_no, po_line_id,
  description, quantity, unit_price, line_amount
) VALUES (
  2, 2, 1, 2,
  'Autonomous Database storage credits per PO-2025-0002.',
  400000, 0.15, 60000.00
);

------------------------------------------------------------
-- 9. PAYMENTS
------------------------------------------------------------

INSERT INTO erp_payments (
  payment_id, payment_number, vendor_id, invoice_id,
  payment_date, amount, currency_code, payment_method,
  status, created_by, created_at
) VALUES (
  1, 'PAY-2025-0001', 1, 1,
  DATE '2025-04-10', 40000.00, 'SGD',
  'BANK_TRANSFER', 'PARTIALLY_APPLIED', 3, SYSTIMESTAMP - NUMTODSINTERVAL(10, 'DAY')
);

INSERT INTO erp_payments (
  payment_id, payment_number, vendor_id, invoice_id,
  payment_date, amount, currency_code, payment_method,
  status, created_by, created_at
) VALUES (
  2, 'PAY-2025-0002', 3, 2,
  DATE '2025-05-05', 60000.00, 'USD',
  'BANK_TRANSFER', 'POSTED', 3, SYSTIMESTAMP - NUMTODSINTERVAL(5, 'DAY')
);

------------------------------------------------------------
-- 10. APPROVAL RULES, REQUESTS, ACTIONS
------------------------------------------------------------

INSERT INTO erp_approval_rules (
  rule_id, module_code, min_amount, max_amount,
  cost_centre_id, approver_user_id, is_active, created_at
) VALUES (
  1, 'INVOICE', 0.00, 1000000.00, 1, 3, 'Y', SYSTIMESTAMP - NUMTODSINTERVAL(90, 'DAY')
);

/* Approval requests for invoices */
INSERT INTO erp_approval_requests (
  request_id, module_code, entity_id, rule_id,
  requested_by, requested_at, status
) VALUES (
  1, 'INVOICE', 1, 1,
  2, SYSTIMESTAMP - NUMTODSINTERVAL(24, 'DAY'), 'APPROVED'
);

INSERT INTO erp_approval_requests (
  request_id, module_code, entity_id, rule_id,
  requested_by, requested_at, status
) VALUES (
  2, 'INVOICE', 2, 1,
  2, SYSTIMESTAMP - NUMTODSINTERVAL(17, 'DAY'), 'APPROVED'
);

/* Approval actions */
INSERT INTO erp_approval_actions (
  action_id, request_id, action_user_id, action_type,
  action_date, comments
) VALUES (
  1, 1, 3, 'APPROVE',
  SYSTIMESTAMP - NUMTODSINTERVAL(23, 'DAY'),
  'Invoice within OCI budget – approved by Finance Manager.'
);

INSERT INTO erp_approval_actions (
  action_id, request_id, action_user_id, action_type,
  action_date, comments
) VALUES (
  2, 2, 3, 'APPROVE',
  SYSTIMESTAMP - NUMTODSINTERVAL(16, 'DAY'),
  'Zoom OCI credits aligned with forecast consumption – approved.'
);

COMMIT;