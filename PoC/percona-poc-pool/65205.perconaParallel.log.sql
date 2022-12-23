select  
  subq_1.c7 as c0, 
  case when null XOR
-- 474292028
 subq_1.c10 then subq_1.c9 else subq_1.c9 end
     as c1, 
  subq_1.c1 as c2, 
  subq_1.c10 as c3
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c10 as c1, 
        case when EXISTS (
            select  
                ref_1.ttt as c0
              from 
                students3 as ref_1
              where subq_0.c2 is NULL) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c2, 
        subq_0.c5 as c3, 
        subq_0.c11 as c4, 
        subq_0.c8 as c5, 
        subq_0.c12 as c6, 
        (select ttt from students3)
           as c7, 
        subq_0.c3 as c8, 
        subq_0.c8 as c9, 
        subq_0.c11 as c10
      from 
        (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.xxxxxxxx as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_0.student_id4 as c3, 
              ref_0.student_id4 as c4, 
              ref_0.student_id4 as c5, 
              ref_0.xxxxxxxx as c6, 
              ref_0.ttt as c7, 
              ref_0.student_id4 as c8, 
              ref_0.student_id4 as c9, 
              74 as c10, 
              ref_0.student_id4 as c11, 
              (select xxxxxxxx from students3)
                 as c12
            from 
              students3 as ref_0
            where (1<>1)) as subq_0
      where (subq_0.c2 *
-- 1583518296
 subq_0.c6) 
        and (subq_0.c7 MOD
-- 523005222
 coalesce(subq_0.c4,
            subq_0.c9))) as subq_1
where case when (select ttt from students3)
         is not NULL then subq_1.c6 else subq_1.c6 end
     XOR
-- 474292028
 subq_1.c9