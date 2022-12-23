select  
  subq_0.c0 as c0
from 
  (select  
        ref_5.ttt as c0
      from 
        students as ref_0
          inner join students as ref_1
                inner join students3 as ref_2
                on (ref_2.xxxxxxxx >=
-- 683586264
 ref_2.xxxxxxxx)
              right join students as ref_3
              on (EXISTS (
                  select  
                      49 as c0, 
                      ref_3.student_id as c1, 
                      (select student_id2 from students)
                         as c2, 
                      ref_1.student_id as c3
                    from 
                      students3 as ref_4
                    where ref_4.student_id4 <=
-- 1713038461
 ref_4.ttt))
            left join students3 as ref_5
            on (ref_1.student_id3 ||
-- 461909387
 (select student_id4 from students3)
                  )
          on (ref_0.student_id = ref_2.student_id4 )
      where ((ref_2.student_id4 /
-- 1269698377
 ref_1.student_id2) 
          and (ref_3.student_id2 XOR
-- 1088132142
 ref_2.ttt)) 
        and (ref_2.xxxxxxxx >=
-- 683586264
 ref_2.xxxxxxxx)) as subq_0
where case when null ^
-- 459169293
 (select xxxxxxxx from students3)
         then case when ((select student_id from students)
             >=
-- 1424061614
 22) 
        or ((99 OR
-- 471910658
 (select xxxxxxxx from students3)
              ) 
          and ((subq_0.c0 <=
-- 87874492
 (select xxxxxxxx from students3)
                ) 
            or (subq_0.c0 <
-- 2140444014
 null))) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       else case when ((select student_id from students)
             >=
-- 1424061614
 22) 
        or ((99 OR
-- 471910658
 (select xxxxxxxx from students3)
              ) 
          and ((subq_0.c0 <=
-- 87874492
 (select xxxxxxxx from students3)
                ) 
            or (subq_0.c0 <
-- 2140444014
 null))) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       end
     >
-- 947186516
 VALUES
-- 1297451
(
    subq_0.c0)