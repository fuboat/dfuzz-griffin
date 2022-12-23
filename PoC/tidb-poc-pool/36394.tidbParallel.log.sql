select  
  subq_1.c6 as c0, 
  subq_1.c8 as c1, 
  18 as c2, 
  nullif(subq_1.c7,
    subq_1.c6) as c3, 
  subq_1.c5 as c4, 
  subq_1.c9 as c5, 
  subq_1.c8 as c6, 
  subq_1.c8 as c7
from 
  (select  
        ref_4.ttt as c0, 
        75 as c1, 
        ref_2.student_id4 as c2, 
        ref_3.ttt as c3, 
        ref_4.student_id4 as c4, 
        ref_3.ttt as c5, 
        ref_2.xxxxxxxx as c6, 
        ref_2.xxxxxxxx as c7, 
        ref_3.student_id4 as c8, 
        subq_0.c1 as c9
      from 
        (select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id3 as c4, 
                ref_0.student_id3 as c5, 
                ref_0.student_id2 as c6
              from 
                students as ref_0
              where null /
-- 387346491
 null) as subq_0
          left join students as ref_1
            inner join students3 as ref_2
                inner join students3 as ref_3
                on (ref_2.xxxxxxxx =
-- 155789224
 ref_3.ttt)
              right join students3 as ref_4
              on ((select xxxxxxxx from students3)
                     AND
-- 332266748
 ref_2.ttt)
            on (ref_1.student_id = ref_4.student_id4 )
          on ((select ttt from students3)
                 XOR
-- 1282648518
 ref_2.xxxxxxxx)
      where (subq_0.c2 is NULL) 
        or (ref_4.xxxxxxxx |
-- 2033505236
 subq_0.c1)) as subq_1
where case when case when (1<>1) then subq_1.c5 else subq_1.c5 end
         XOR
-- 1745790417
 subq_1.c3 then case when subq_1.c2 is NULL then VALUES
-- 336428585
(
        subq_1.c8) else VALUES
-- 336428585
(
        subq_1.c8) end
       else case when subq_1.c2 is NULL then VALUES
-- 336428585
(
        subq_1.c8) else VALUES
-- 336428585
(
        subq_1.c8) end
       end
     <=
-- 1369321801
 subq_1.c8