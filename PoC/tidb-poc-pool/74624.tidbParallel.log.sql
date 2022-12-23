select  
  subq_3.c3 as c0, 
  subq_2.c0 as c1, 
  subq_1.c1 as c2, 
  27 as c3, 
  subq_2.c0 as c4, 
  subq_2.c0 as c5, 
  subq_2.c0 as c6
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1
        from 
          (select  
                ref_0.student_id as c0
              from 
                students as ref_0
              where (1=1)) as subq_0
        where (((select ttt from students3)
                 is not NULL) 
            or ((1<>1))) 
          and (((subq_0.c0 >=
-- 777210498
 subq_0.c0) 
              or ((1=1))) 
            and (EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students3 as ref_1
                where ref_1.ttt %
-- 1125898167
 (select ttt from students3)
                    )))) as subq_1
    inner join (select  
            74 as c0
          from 
            students3 as ref_2
          where (ref_2.student_id4 is not NULL) 
            and (ref_2.ttt is NULL)) as subq_2
      left join (select  
            (select student_id4 from students3)
               as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.student_id4 as c2, 
            ref_3.student_id4 as c3, 
            ref_3.xxxxxxxx as c4
          from 
            students3 as ref_3
          where ref_3.ttt %
-- 1125898167
 ref_3.ttt) as subq_3
      on ((subq_3.c1 >=
-- 212251746
 subq_3.c0) 
          and (subq_3.c0 is not NULL))
    on (subq_1.c0 = subq_2.c0 )
where nullif(INET_ATON
-- 1401262337
(
      subq_1.c0),
    (select ttt from students3)
      ) =
-- 382697713
 subq_3.c2