select  
  52 as c0, 
  ref_0.student_id3 as c1, 
  ref_0.student_id as c2, 
  32 as c3, 
  case when (subq_0.c4 &&
-- 1610120709
 subq_0.c10) 
      and (subq_0.c11 /
-- 1476153275
 ref_0.student_id2) then subq_0.c0 else subq_0.c0 end
     as c4, 
  ref_0.student_id2 as c5, 
  subq_0.c5 as c6, 
  nullif(ref_0.student_id2,
    subq_0.c5) as c7, 
  ref_0.student_id2 as c8
from 
  students as ref_0
    left join (select  
          ref_1.ttt as c0, 
          ref_1.student_id4 as c1, 
          ref_2.student_id3 as c2, 
          ref_2.student_id2 as c3, 
          (select student_id from students)
             as c4, 
          ref_2.student_id as c5, 
          ref_1.xxxxxxxx as c6, 
          ref_2.student_id2 as c7, 
          41 as c8, 
          ref_1.ttt as c9, 
          ref_1.xxxxxxxx as c10, 
          ref_1.ttt as c11, 
          ref_2.student_id3 as c12
        from 
          students3 as ref_1
            inner join students as ref_2
            on (ref_2.student_id3 <>
-- 1856669179
 null)
        where ref_1.xxxxxxxx *
-- 8936987
 ref_2.student_id2) as subq_0
    on (subq_0.c10 MOD
-- 1297893529
 ref_0.student_id)
where subq_0.c9 >=
-- 1277849958
 VALUES
-- 1517358825
(
    subq_0.c12)