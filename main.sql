CREATE TABLE Test_Cases (
    id INT PRIMARY KEY,
    test_name VARCHAR(255),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE Test_Results (
    id INT PRIMARY KEY,
    test_case_id INT,
    result BOOLEAN,
    error_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_case_id) REFERENCES Test_Cases(id)
);

CREATE TABLE Test_Runs (
    id INT PRIMARY KEY,
    test_case_id INT,
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP,
    result BOOLEAN,
    FOREIGN KEY (test_case_id) REFERENCES Test_Cases(id)
);

DELIMITER //
CREATE PROCEDURE Run_Test(IN test_case_id INT)
BEGIN
    INSERT INTO Test_Runs (test_case_id) VALUES (test_case_id);
    SET @test_run_id = LAST_INSERT_ID();
    CALL Run_Test_Case(test_case_id, @test_run_id);
    UPDATE Test_Runs SET end_time = NOW() WHERE id = @test_run_id;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE Run_Test_Case(IN test_case_id INT, IN test_run_id INT)
BEGIN
    DECLARE result BOOLEAN;
    DECLARE error_message TEXT;
    SET result = Test_Case_Result(test_case_id);
    IF result THEN
        INSERT INTO Test_Results (test_case_id, result) VALUES (test_case_id, TRUE);
    ELSE
        SET error_message = Get_Error_Message(test_case_id);
        INSERT INTO Test_Results (test_case_id, result, error_message) VALUES (test_case_id, FALSE, error_message);
    END IF;
    UPDATE Test_Runs SET result = result WHERE id = test_run_id;
END //
DELIMITER ;

DELIMITER //
CREATE FUNCTION Test_Case_Result(IN test_case_id INT) RETURNS BOOLEAN
BEGIN
    DECLARE result BOOLEAN;
    SET result = (SELECT COUNT(*) FROM Test_Cases WHERE id = test_case_id AND description LIKE '%pass%');
    RETURN result;
END //
DELIMITER ;

DELIMITER //
CREATE FUNCTION Get_Error_Message(IN test_case_id INT) RETURNS TEXT
BEGIN
    DECLARE error_message TEXT;
    SET error_message = (SELECT description FROM Test_Cases WHERE id = test_case_id);
    RETURN error_message;
END //
DELIMITER ;

INSERT INTO Test_Cases (id, test_name, description) VALUES
(1, 'Test Case 1', 'This is a test case that should pass'),
(2, 'Test Case 2', 'This is a test case that should fail');

CALL Run_Test(1);
CALL Run_Test(2);

SELECT * FROM Test_Runs;
SELECT * FROM Test_Results;