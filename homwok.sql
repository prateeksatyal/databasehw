create database contact_b;
use contact_b;

create table contacts(
contact_id int auto_increment primary key,
name varchar(100) not null,
phone varchar(20) not null,
email varchar(20),
city varchar(20)
);

insert into contacts(name,phone,email,city)
values('ram','9855555555','chatgpt@gmail.com','ktm');

-- question number 
DELIMITER //
create procedure add_contact(
    in p_name varchar(100),
    in p_phone VARCHAR(20),
    in p_email VARCHAR(100),
    in p_city VARCHAR(50)
)
begin
    if p_name = '' or p_phone = '' then
        select 'Error: Name and Phone cannot be empty!' as Message;
    else
        insert into Contacts(name, phone, email, city)
        values(p_name, p_phone, p_email, p_city);
        SELECT LAST_INSERT_ID() AS contact_id,
               'Contact added successfully!' AS Message;
    END IF;
END //
DELIMITER ;


DELIMITER //
create procedure search_contact(
    in p_partial_name varchar(100)
)
begin
    select * from Contacts
    where name like concat('%', p_partial_name, '%');
end //
DELIMITER ;

DELIMITER //

create procedure update_phone(
    in p_contact_id int,
    in p_new_phone varchar(20)
)
begin
-- Check if contact exists
    if exists (
        select * from Contacts
        where contact_id = p_contact_id
    ) 
    then -- Update phone number
        update Contacts
        set phone = p_new_phone
        where contact_id = p_contact_id;
        select 'Phone number updated successfully!' as Message;
        else
        select 'Error: Contact not found!' as Message;
end if;
end //
DELIMITER ;

DELIMITER //
create procedure delete_contact(
    in p_contact_id int
)
begin
if exists (
select * from Contacts where contact_id = p_contact_id
)
then
delete from Contacts
where contact_id = p_contact_id;
select 'Contact deleted successfully!' as Message;
else
select 'Error: Contact not found!' as Message;
end if;
end//
DELIMITER ;


