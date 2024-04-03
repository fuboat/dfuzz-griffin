CREATE PROCEDURE p1 ( ) SELECT NULL , NULL , NULL , NULL , NULL , NULL , ( 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , ( SELECT ( 1 + 1 ) UNION SELECT 1 ) ) , 5 < TRUE AND x < 1 ;  
CALL p1 ( ) ;
CALL p1 ( ) ; 