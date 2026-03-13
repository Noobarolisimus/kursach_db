-- Active: 1773309916928@@127.0.0.1@5432@kursach

CREATE TABLE railway.crews (
    crew_id integer PRIMARY KEY,
    name varchar UNIQUE NOT NULL
);

CREATE TABLE railway.stations (
    station_id integer PRIMARY KEY,
    name varchar NOT NULL,
    TIN varchar UNIQUE NOT NULL,
    address varchar NOT NULL
);

CREATE TABLE railway.train_types (
    train_type_id integer PRIMARY KEY,
    name varchar UNIQUE NOT NULL
);

CREATE TABLE railway.trains (
    train_id integer PRIMARY KEY,
    station_id integer REFERENCES railway.stations,
    train_type_id integer REFERENCES railway.train_types,
    name varchar NOT NULL
);

CREATE TABLE railway.job_titles (
    job_title_id integer PRIMARY KEY,
    name varchar UNIQUE NOT NULL
);

-- TODO? Добавить PRIMARY поле по типу id?
CREATE TABLE railway.human_stuff (
    station_id integer REFERENCES railway.stations,
    TIN varchar UNIQUE NOT NULL,
    full_name varchar NOT NULL,
    job_title_id integer REFERENCES railway.job_titles,
    crew_id integer REFERENCES railway.crews
);

CREATE TABLE railway.routes (
    route_id bigint PRIMARY KEY,
    train_id integer REFERENCES railway.trains,
    owner_station_id integer REFERENCES railway.stations,
    departure_station_id integer REFERENCES railway.stations,
    arrival_station_id integer REFERENCES railway.stations,
    departure_time timestamp with time zone NOT NULL,  -- Отбытие.
    arrival_time timestamp with time zone NOT NULL,  -- Прибытие.
    crew_id integer REFERENCES railway.crews,
    CHECK (departure_time < arrival_time)
);

CREATE TABLE railway.routes_data (
    route_id bigint REFERENCES railway.routes,
    waypoint_id int NOT NULL,
    waypoint_station_id integer REFERENCES railway.stations,
    arrival_time timestamp with time zone NOT NULL,  -- Прибытие.
    departure_time timestamp with time zone NOT NULL,  -- Отбытие.
    CHECK (arrival_time < departure_time)
);



-- ● справочник бригад (_код бригады_, наименование бригады, ...)
-- ● вокзалы (_код вокзала_, наименование, ИНН, адрес, ...)
    -- ● типы поездов (_код типа поезда_, наименование типа, ...)
    -- ● поезда (_код вокзала_, _код поезда_, код типа поезда, название, ...)
    -- ● должности (_код должности_, наименование должности, ...)
    -- ● персонал (_код вокзала_, _ИНН человека_, ФИО, код должности, код бригады, ...)
-- ● маршруты (_код маршрута_, код вокзала владельца, код поезда, код вокзала отправления, код вокзала прибытия, время отправления, время прибытия, код бригады, ...)
    -- ● данные маршрутов (_код маршрута_, номер остановки, код вокзала остановки, время прибытия, время убытия, ...)