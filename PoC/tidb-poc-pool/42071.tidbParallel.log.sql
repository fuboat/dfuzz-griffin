select  
  100 as c0, 
  subq_0.c2 as c1, 
  subq_1.c2 as c2, 
  subq_0.c9 as c3, 
  ref_8.student_id3 as c4, 
  subq_1.c0 as c5, 
  subq_1.c1 as c6, 
  nullif(case when subq_0.c6 >
-- 1682085273
 subq_0.c9 then ref_7.student_id3 else ref_7.student_id3 end
      ,
    (select student_id4 from students3)
      ) as c7
from 
  (select  
            ref_4.student_id4 as c0, 
            ref_5.student_id3 as c1, 
            ref_3.student_id2 as c2, 
            ref_4.xxxxxxxx as c3, 
            ref_2.student_id as c4, 
            ref_4.xxxxxxxx as c5, 
            ref_3.student_id3 as c6, 
            ref_3.student_id as c7, 
            ref_1.student_id4 as c8, 
            ref_3.student_id as c9
          from 
            students as ref_0
                inner join students3 as ref_1
                  inner join students as ref_2
                  on ((1<>1))
                on (ref_0.student_id2 = ref_2.student_id )
              right join students as ref_3
                  inner join students3 as ref_4
                  on (ref_4.ttt <>
-- 1973387981
 ref_4.ttt)
                inner join students as ref_5
                on (ref_4.xxxxxxxx &
-- 1036140795
 ref_3.student_id2)
              on (ref_0.student_id OR
-- 1748806355
 ref_3.student_id3)
          where ref_3.student_id is NULL) as subq_0
      right join (select  
            ref_6.xxxxxxxx as c0, 
            ref_6.ttt as c1, 
            ref_6.ttt as c2
          from 
            students3 as ref_6
          where ref_6.student_id4 ^
-- 126401947
 ref_6.ttt) as subq_1
      on (subq_1.c1 <>
-- 1967681095
 (select xxxxxxxx from students3)
            )
    right join students as ref_7
      left join students as ref_8
      on (ref_7.student_id2 is not NULL)
    on (ref_8.student_id3 *
-- 1231192379
 VALUES
-- 1777322269
(
          ref_8.student_id2))
where subq_1.c1 LIKE
-- 1722060049
 subq_1.c0