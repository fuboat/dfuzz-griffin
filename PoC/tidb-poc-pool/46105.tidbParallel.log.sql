select  
  coalesce(ref_5.student_id4,
    subq_0.c4) as c0, 
  ref_5.xxxxxxxx as c1, 
  subq_1.c1 as c2
from 
  students3 as ref_0
      right join (select  
            ref_2.xxxxxxxx as c0, 
            ref_1.student_id4 as c1, 
            ref_2.student_id4 as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_2.student_id4 as c4, 
            84 as c5
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on ((ref_2.student_id4 >
-- 700108581
 ref_1.ttt) 
                  or ((EXISTS (
                      select  
                          ref_3.student_id4 as c0, 
                          ref_3.ttt as c1
                        from 
                          students3 as ref_3
                        where ref_3.ttt is NULL)) 
                    and (ref_2.xxxxxxxx ^
-- 2004187516
 ref_2.xxxxxxxx)))
          where ref_2.ttt is not NULL) as subq_0
      on (ref_0.ttt &
-- 2001100545
 subq_0.c5)
    inner join (select  
            ref_4.student_id as c0, 
            99 as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id as c3, 
            ref_4.student_id3 as c4, 
            ref_4.student_id3 as c5, 
            ref_4.student_id2 as c6
          from 
            students as ref_4
          where (null ||
-- 74552805
 (select xxxxxxxx from students3)
                ) 
            and (null MOD
-- 696947386
 ref_4.student_id)) as subq_1
      left join students3 as ref_5
      on (subq_1.c1 >=
-- 255789528
 ref_5.ttt)
    on (subq_0.c1 = ref_5.student_id4 )
where VALUES
-- 1118520168
(
    ref_0.xxxxxxxx) <>
-- 2058657199
 subq_1.c4