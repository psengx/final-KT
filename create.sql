create table plans (
	id INT not null unique,
	name VARCHAR(20) not null unique,
	days INT not null,
	price INT not null,
	primary key (id)
)

create table clients (
	id UUID not null unique,
	first_name VARCHAR(50) not null,
	last_name VARCHAR(50) not null,
	passport VARCHAR(11) not null unique,
	phone VARCHAR(20) not null unique,
	plan INT not null,
	coach_id UUID,
	join_date date not null,
	primary key (id),
	foreign key (plan) references plans (id),
	foreign key (coach_id) references coaches (id)
)

create table coaches (
	id UUID not null unique,
	first_name VARCHAR(50) not null,
	last_name VARCHAR(50) not null,
	passport VARCHAR(11) not null unique,
	phone VARCHAR(20) not null unique,
	branch_id UUID not null,
	room_id INT not null,
	primary key (id),
	foreign key (branch_id) references branches (id),
	Foreign Key (room_id) REFERENCES rooms (id)
)

create table branches (
	id UUID not null unique,
	address VARCHAR(100) not null unique,
	phone VARCHAR(20) not null unique,
	primary key (id)
)

create table attendances (
	client_id UUID not null,
	branch_id UUID not null,
	entry_time timestamp not null,
	exit_time timestamp not null,
	foreign key (branch_id) references branches (id),
	foreign key (client_id) references clients (id)
)

create table statuses (
	id INT not null unique,
	name VARCHAR(20),
	primary key (id)
)

create table personal_workouts (
	client_id UUID not null,
	coach_id UUID not null,
	branch_id UUID not null,
	datetime timestamp not null,
	room_id INT not null,
	status INT,
	foreign key (branch_id) references branches (id),
	foreign key (client_id) references clients (id),
	foreign key (coach_id) references coaches (id),
	foreign key (room_id) references rooms (id)
)

create table rooms (
	id INT not null unique,
	name VARCHAR(50) not null,
	primary key(id)
)

create table spa_services (
	id INT not null unique, 
	name VARCHAR(50) not null,
	price INT not null,
	duration INT not null,
	primary key (id)
)

create table spa_records (
	client_id UUID not null,	
	spa_service_id INT not null,
	couch_id UUID,
	datetime timestamp not null,
	foreign key (client_id) references clients (id),
	foreign key (spa_service_id) references spa_services (id),
	Foreign Key (couch_id) REFERENCES coaches (id)
)