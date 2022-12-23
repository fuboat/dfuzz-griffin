select  
  (select xxxxxxxx from students3)
     as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id3 as c2
        from 
          students as ref_0
        where ref_0.student_id2 %
-- 137806862
 (select xxxxxxxx from students3)
            ) as subq_0
    left join students3 as ref_1
      inner join (select  
            ref_3.student_id as c0, 
            ref_2.ttt as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id3 as c3
          from 
            students3 as ref_2
              left join students as ref_3
              on (ref_2.xxxxxxxx <=
-- 620145550
 ref_2.ttt)
          where ref_2.ttt >
-- 1371499336
 ref_2.xxxxxxxx) as subq_1
      on (subq_1.c1 is NULL)
    on (subq_1.c1 !=
-- 1804289383
 null)
where nullif(VALUES
-- 1612071710
(
      subq_0.c0),
    coalesce(subq_0.c2,
      ref_1.student_id4)) =
-- 555996658
 subq_1.c2