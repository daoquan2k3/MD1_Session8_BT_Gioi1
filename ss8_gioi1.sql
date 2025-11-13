create table ss8_gioi1.employees (
    emp_id serial primary key ,
    emp_name varchar(100),
    job_level int,
    salary numeric
);

create or replace procedure ss8_gioi1.adjust_salary(
    p_emp_id int,
    out p_new_salary numeric
) language plpgsql
as $$
DECLARE
    v_current_salary numeric;
    v_job_level int;
begin
        -- Nhận emp_id của nhân viên
        select salary, job_level
        into v_current_salary, v_job_level
        from ss8_gioi1.employees
        where emp_id = p_emp_id;

        -- Kiểm tra nhân viên có tồn tại
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Employee with emp_id % not found', p_emp_id;
        END IF;
        --tăng luong
        case v_job_level
            when 1 then
                p_new_salary := v_current_salary + 1.05;
            when 2 then
                p_new_salary := v_current_salary + 1.10;
            when 3 then
                p_new_salary := v_current_salary + 1.15;
            else
                raise exception 'Invalid job_level: % for emp_id %', v_job_level, p_emp_id;
        end case ;
        -- cập nhật lương
        update ss8_gioi1.employees
        set salary = p_new_salary
        where emp_id = p_emp_id;
    end;
$$;

DO $$
    DECLARE
        new_sal NUMERIC;
    BEGIN
        CALL ss8_gioi1.adjust_salary(1, new_sal);
        RAISE NOTICE 'New salary: %', new_sal;
    END;
$$;

SELECT * FROM ss8_gioi1.employees WHERE emp_id = 1;