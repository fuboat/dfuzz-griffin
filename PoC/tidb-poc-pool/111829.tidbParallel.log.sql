select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_2.student_id2 as c0
      from 
        students as ref_0
          inner join students as ref_1
            left join students as ref_2
            on ((select ttt from students3)
                   ||
-- 257675105
 (select ttt from students3)
                  )
          on (EXISTS (
              select  
                  27 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id3 as c2, 
                  87 as c3, 
                  (select student_id4 from students3)
                     as c4, 
                  ref_0.student_id as c5, 
                  32 as c6, 
                  ref_3.xxxxxxxx as c7, 
                  ref_3.student_id4 as c8
                from 
                  students3 as ref_3
                where ref_3.xxxxxxxx /
-- 1784639529
 ref_3.ttt))
      where (((select xxxxxxxx from students3)
               >=
-- 501772890
 ref_1.student_id2) 
          and ((1=1))) 
        or (ref_0.student_id is not NULL)) as subq_0
where (subq_0.c0 >
-- 524688209
 VALUES
-- 326127303
(
      subq_0.c0)) 
  or ((select ttt from students3)
       MOD
-- 400000569
 coalesce((select student_id4 from students3)
        ,
      subq_0.c0))