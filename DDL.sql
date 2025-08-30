CREATE TABLE proj."storage" (
  STORAGE_ID integer primary key,
  ADDRESS char(64) not null
);

CREATE TABLE proj."darkstore" (
  DARKSTORE_ID integer primary key,
  STORAGE_ID integer,
  FOREIGN KEY (STORAGE_ID) REFERENCES proj."storage" (STORAGE_ID),
  ADDRESS char(64) not null
);

CREATE TABLE proj."product" (
  PRODUCT_ID integer primary key,
  TITLE char(64) not null,
  PRICE numeric,
  CATEGORY char(64),
  check (price > 0),
  check (category = 'food' or category = 'beverage' or category = 'fruit' or category = 'vegetable' or category = 'other')
);

CREATE TABLE proj."darkstore-product" (
  DARKSTORE_ID integer,
  FOREIGN KEY (DARKSTORE_ID) REFERENCES proj."darkstore" (DARKSTORE_ID),
  PRODUCT_ID integer,
  FOREIGN KEY (PRODUCT_ID) REFERENCES proj."product" (PRODUCT_ID),
  AMOUNT_PREV integer,
  check (AMOUNT_PREV >= 0),
  AMOUNT_CURR integer,
  check (AMOUNT_CURR >= 0),
  UPDATE_TTM timestamp not null
);

CREATE TABLE proj."courier" (
  COURIER_ID integer primary key,
  DARKSTORE_ID integer,
  FOREIGN KEY (DARKSTORE_ID) REFERENCES proj."darkstore" (DARKSTORE_ID),
  NAME char(64) not null,
  PHONE_NO bigint not null,
  PASSPORT_NO bigint not null,
  BIRTH_DT timestamp not null
);

CREATE TABLE proj."client" (
  CLIENT_ID integer primary key,
  NAME char(64) not null,
  PHONE_NO bigint not null,
  BIRTH_DT timestamp not null
);

CREATE TABLE proj."order" (
  ORDER_ID integer primary key,
  COURIER_ID integer,
  FOREIGN KEY (COURIER_ID) REFERENCES proj."courier" (COURIER_ID),
  CLIENT_ID integer,
  FOREIGN KEY (CLIENT_ID) REFERENCES proj."client" (CLIENT_ID),
  DESTINATION char(64) not null,
  TIME timestamp not null
);

CREATE TABLE proj."order-product" (
  ORDER_ID integer,
  FOREIGN KEY (ORDER_ID) REFERENCES proj."order" (ORDER_ID),
  PRODUCT_ID integer,
  FOREIGN KEY (PRODUCT_ID) REFERENCES proj."product" (PRODUCT_ID),
  AMOUNT integer,
  check (amount > 0)
);

ALTER TABLE proj."client" ADD GENDER char(1) check (GENDER = 'F' OR GENDER = 'M');

