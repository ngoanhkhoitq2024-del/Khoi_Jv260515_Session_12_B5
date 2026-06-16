-- 1. Tạo bảng employees
CREATE TABLE employees (
    emp_id   SERIAL PRIMARY KEY,
    name     VARCHAR(50),
    position VARCHAR(50)
);

-- 2. Tạo bảng employee_log
CREATE TABLE employee_log (
    log_id      SERIAL PRIMARY KEY,
    emp_name    VARCHAR(50),
    action_time TIMESTAMP
);

-- Thêm một vài nhân viên mẫu để lát nữa chạy lệnh UPDATE
INSERT INTO employees (name, position)
VALUES ('Nguyen Van A', 'Developer'),
       ('Tran Thi B', 'Tester');

-- 3. Viết TRIGGER AFTER UPDATE để ghi log khi thông tin nhân viên thay đổi
CREATE OR REPLACE FUNCTION trigger_update_employee()
RETURNS TRIGGER AS $$
    BEGIN
        INSERT INTO employee_log(emp_name, action_time)
        VALUES (NEW.name, NOW());
        RETURN NEW;
    END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER after_update_employee
    AFTER UPDATE ON employees
    FOR EACH ROW
EXECUTE FUNCTION trigger_update_employee();

-- 4. Thực hiện UPDATE và kiểm tra bảng employee_log
UPDATE employees
SET position = 'Manager'
WHERE name = 'Nguyen Van A';

SELECT * FROM employees;
SELECT * FROM employee_log;