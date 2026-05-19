CREATE TRIGGER dbo.lost_credits
ON takes
AFTER DELETE
AS
BEGIN
    UPDATE student
    SET tot_cred = tot_cred - c.credits
    FROM student s
    INNER JOIN deleted d
        ON s.ID = d.ID
    INNER JOIN course c
        ON d.course_id = c.course_id;
END;
GO
