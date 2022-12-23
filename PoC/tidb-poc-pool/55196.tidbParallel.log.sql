select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_1.c0 as c2, 
  ref_0.student_id2 as c3, 
  subq_0.c0 as c4, 
  ATAN
-- 1360285121
(
    (select ttt from students3)
      ,
    subq_0.c0) as c5
from 
  students as ref_0
    right join (select  
            ref_1.student_id3 as c0
          from 
            students as ref_1
              inner join students3 as ref_2
              on ((1<>1))
          where (1<>1)) as subq_0
      inner join (select  
            ref_3.student_id3 as c0, 
            ref_3.student_id2 as c1, 
            (select student_id3 from students)
               as c2
          from 
            students as ref_3
          where (ref_3.student_id2 is NULL) 
            and ((select xxxxxxxx from students3)
                 *
-- 2051856142
 ref_3.student_id2)) as subq_1
      on (subq_1.c2 is not NULL)
    on (case when ((null >
-- 145007311
 subq_1.c0) 
              or (subq_1.c2 LIKE
-- 1934857790
 (select student_id from students)
                  )) 
            and ((86 *
-- 116982279
 null) 
              and ((1=1))) then null else null end
           <
-- 898073077
 (select xxxxxxxx from students3)
          )
where case when ref_0.student_id3 is not NULL then VALUES
-- 2117527977
(
      subq_1.c1) else VALUES
-- 2117527977
(
      subq_1.c1) end
     LIKE
-- 932074308
 null