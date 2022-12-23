select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.ttt as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
        where ref_0.student_id4 MOD
-- 1771503883
 ref_0.xxxxxxxx) as subq_0
    left join (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_1.ttt as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.ttt as c4, 
          ref_2.student_id4 as c5, 
          ref_2.xxxxxxxx as c6, 
          ref_2.xxxxxxxx as c7, 
          (select student_id3 from students)
             as c8, 
          46 as c9, 
          ref_2.xxxxxxxx as c10, 
          ref_1.ttt as c11
        from 
          students3 as ref_1
            left join students3 as ref_2
            on ((1=1))
        where ref_1.student_id4 <>
-- 2047802363
 ref_1.xxxxxxxx) as subq_1
    on ((subq_0.c1 is not NULL) 
        or (25 ^
-- 2103995154
 subq_0.c2))
where case when (null LIKE
-- 1712378612
 subq_1.c1) 
      and (VALUES
-- 1403667873
(
          subq_1.c11) <
-- 160370627
 subq_1.c6) then subq_0.c1 else subq_0.c1 end
     is NULL