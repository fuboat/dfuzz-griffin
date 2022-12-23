select  
  (select student_id from students)
     as c0, 
  subq_1.c2 as c1
from 
  students3 as ref_0
    right join (select  
          case when subq_0.c0 is NULL then subq_0.c0 else subq_0.c0 end
             as c0, 
          subq_0.c0 as c1, 
          case when 67 is NULL then subq_0.c0 else subq_0.c0 end
             as c2
        from 
          (select  
                ref_1.ttt as c0
              from 
                students3 as ref_1
              where (ref_1.ttt is not NULL) 
                and ((ref_1.student_id4 >=
-- 1309383303
 ref_1.student_id4) 
                  and ((select student_id3 from students)
                       is NULL))) as subq_0
        where ((select xxxxxxxx from students3)
               &
-- 317097467
 null) 
          or (subq_0.c0 =
-- 1950955939
 (select xxxxxxxx from students3)
              )) as subq_1
    on (32 /
-- 1789366143
 ref_0.student_id4)
where ref_0.student_id4 ||
-- 1725138377
 VALUES
-- 1001271361
(
    ref_0.xxxxxxxx)