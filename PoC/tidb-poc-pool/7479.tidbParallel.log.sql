select  
  subq_0.c0 as c0, 
  coalesce(ref_1.student_id2,
    ref_1.student_id) as c1, 
  subq_2.c0 as c2, 
  subq_2.c0 as c3, 
  subq_1.c2 as c4, 
  subq_1.c4 as c5, 
  subq_1.c1 as c6, 
  subq_0.c0 as c7, 
  subq_2.c0 as c8, 
  (select xxxxxxxx from students3)
     as c9, 
  subq_2.c0 as c10, 
  subq_2.c0 as c11, 
  nullif(subq_2.c0,
    ref_1.student_id3) as c12
from 
  (select  
            ref_0.ttt as c0
          from 
            students3 as ref_0
          where (((1=1)) 
              and (ref_0.student_id4 %
-- 137806862
 ref_0.xxxxxxxx)) 
            and (92 %
-- 149798315
 ref_0.ttt)) as subq_0
      inner join students as ref_1
        left join (select  
              ref_2.ttt as c0, 
              ref_2.student_id4 as c1, 
              ref_2.xxxxxxxx as c2, 
              ref_2.xxxxxxxx as c3, 
              ref_2.xxxxxxxx as c4
            from 
              students3 as ref_2
            where (ref_2.ttt is not NULL) 
              and (ref_2.xxxxxxxx %
-- 572660336
 ref_2.student_id4)) as subq_1
        on (subq_1.c0 MOD
-- 847228023
 ref_1.student_id2)
      on (((1<>1)) 
          and ((1=1)))
    left join (select  
          ref_3.student_id2 as c0
        from 
          students as ref_3
        where json_valid
-- 1024875909
(
            (select ttt from students3)
              ) is NULL) as subq_2
    on (ref_1.student_id2 = subq_2.c0 )
where subq_1.c4 &
-- 855636226
 VALUES
-- 1942739003
(
    subq_1.c2)