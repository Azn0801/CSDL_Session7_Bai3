SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.id
      AND p.payment_date BETWEEN '2024-01-01' AND '2024-12-31'
);