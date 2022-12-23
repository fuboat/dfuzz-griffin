select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  nullif(subq_0.c0,
    subq_0.c0) as c4, 
  subq_0.c0 as c5, 
  nullif(subq_0.c0,
    subq_0.c0) as c6, 
  subq_0.c0 as c7, 
  nullif(41,
    subq_0.c0) as c8, 
  subq_0.c0 as c9, 
  86 as c10, 
  subq_0.c0 as c11, 
  (select student_id4 from students3)
     as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14
from 
  (select  
        ref_2.student_id2 as c0
      from 
        students as ref_0
            left join students as ref_1
            on (null ||
-- 524305153
 (select xxxxxxxx from students3)
                  )
          right join students as ref_2
          on (ref_1.student_id3 = ref_2.student_id )
      where (1=1)) as subq_0
where EXISTS (
  select  
      ref_6.student_id3 as c0, 
      ref_4.student_id3 as c1, 
      ref_4.student_id as c2, 
      coalesce(ref_6.student_id,
        ref_6.student_id) as c3
    from 
      students3 as ref_3
        inner join students as ref_4
          right join students as ref_5
              right join students as ref_6
                left join students3 as ref_7
                on (ref_7.ttt &&
-- 402724286
 ref_7.xxxxxxxx)
              on (ref_7.ttt is NULL)
            left join students3 as ref_8
              right join students3 as ref_9
              on (ref_9.xxxxxxxx ^
-- 1291554098
 ref_8.ttt)
            on (ref_6.student_id |
-- 395279207
 ref_8.ttt)
          on (ref_8.ttt is NULL)
        on ((1<>1))
    where (ref_9.student_id4 *
-- 111537764
 ref_9.xxxxxxxx) 
      or (VALUES
-- 1675439379
(
          ref_3.student_id4) AND
-- 1186090428
 ref_3.xxxxxxxx))