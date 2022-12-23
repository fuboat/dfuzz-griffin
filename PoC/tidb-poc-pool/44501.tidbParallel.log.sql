select  
  case when subq_1.c6 is NULL then subq_1.c0 else subq_1.c0 end
     as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c0 as c1, 
        subq_0.c1 as c2, 
        subq_0.c1 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        subq_0.c1 as c6
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id2 as c1
            from 
              students as ref_0
                inner join students as ref_1
                on (ref_0.student_id3 = ref_1.student_id )
            where (1<>1)) as subq_0
      where subq_0.c1 &
-- 669065093
 (select student_id4 from students3)
          ) as subq_1
where case when EXISTS (
      select  
          ref_4.student_id2 as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id2 as c2, 
          subq_1.c3 as c3, 
          ref_3.ttt as c4
        from 
          students as ref_2
              right join students3 as ref_3
              on ((select xxxxxxxx from students3)
                     OR
-- 235979441
 subq_1.c2)
            right join students as ref_4
            on (ref_3.ttt LIKE
-- 814538696
 ref_3.xxxxxxxx)
        where ref_3.xxxxxxxx ||
-- 1425853378
 VALUES
-- 818213828
(
            ref_3.ttt)) then (select ttt from students3)
       else (select ttt from students3)
       end
     /
-- 1178641342
 case when (coalesce(null,
          (select ttt from students3)
            ) <
-- 1892281246
 null) 
      and ((select xxxxxxxx from students3)
           XOR
-- 639030650
 subq_1.c3) then subq_1.c6 else subq_1.c6 end
    