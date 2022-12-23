select  
  case when (((subq_0.c1 XOR
-- 444298960
 subq_0.c1) 
          or ((subq_0.c1 %
-- 1338620985
 (select ttt from students3)
                ) 
            or ((subq_0.c0 is not NULL) 
              or (subq_0.c0 |
-- 169916240
 (select ttt from students3)
                  )))) 
        or (EXISTS (
          select  
              ref_6.student_id as c0, 
              ref_4.xxxxxxxx as c1, 
              ref_6.student_id3 as c2, 
              ref_6.student_id2 as c3, 
              ref_5.ttt as c4, 
              ref_5.student_id4 as c5
            from 
              students3 as ref_4
                  left join students3 as ref_5
                  on (ref_4.student_id4 %
-- 1639672320
 ref_5.xxxxxxxx)
                inner join students as ref_6
                on (ref_5.student_id4 = ref_6.student_id )
            where (select student_id4 from students3)
                 <
-- 1333726965
 ref_5.ttt))) 
      and ((select ttt from students3)
           !=
-- 36372440
 subq_0.c1) then subq_0.c0 else subq_0.c0 end
     as c0, 
  subq_0.c1 as c1
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        VALUES
-- 546299808
(
          ref_2.xxxxxxxx) as c1, 
        ref_2.student_id4 as c2
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_0.ttt *
-- 754975230
 ref_1.ttt)
          right join students3 as ref_2
          on ((EXISTS (
                select  
                    (select ttt from students3)
                       as c0, 
                    ref_0.ttt as c1, 
                    ref_3.student_id as c2, 
                    ref_2.ttt as c3, 
                    ref_0.ttt as c4, 
                    ref_2.ttt as c5, 
                    ref_1.xxxxxxxx as c6, 
                    ref_3.student_id as c7, 
                    ref_3.student_id as c8, 
                    ref_1.xxxxxxxx as c9, 
                    ref_3.student_id3 as c10, 
                    ref_0.xxxxxxxx as c11
                  from 
                    students as ref_3
                  where ref_3.student_id2 &
-- 1755644008
 null)) 
              or (ref_1.ttt is not NULL))
      where ref_2.ttt >=
-- 560130791
 ref_1.student_id4) as subq_0
where case when subq_0.c2 &&
-- 1469669516
 case when subq_0.c0 <>
-- 17170620
 (select ttt from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
         then subq_0.c1 else subq_0.c1 end
     <
-- 125499895
 subq_0.c1