select  
  TIME
-- 1683137418
(
    ref_2.xxxxxxxx) as c0, 
  subq_1.c0 as c1, 
  ref_0.xxxxxxxx as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  ref_1.xxxxxxxx as c5, 
  ref_0.student_id4 as c6, 
  subq_1.c0 as c7, 
  ref_7.student_id2 as c8, 
  nullif(ref_0.xxxxxxxx,
    ref_3.xxxxxxxx) as c9, 
  subq_1.c0 as c10
from 
  students3 as ref_0
    inner join students3 as ref_1
        right join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
            right join students as ref_4
            on (ref_2.student_id4 = ref_4.student_id )
          right join (select  
                ref_5.student_id2 as c0
              from 
                students as ref_5
              where 75 !=
-- 2071065054
 (select xxxxxxxx from students3)
                  ) as subq_0
          on ((ref_3.xxxxxxxx =
-- 773273718
 ref_2.xxxxxxxx) 
              and (ref_3.xxxxxxxx >=
-- 953483303
 ref_4.student_id2))
        on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
      right join (select  
              ref_6.student_id4 as c0
            from 
              students3 as ref_6
            where ref_6.xxxxxxxx is NULL) as subq_1
        right join students as ref_7
          left join students as ref_8
          on (ref_8.student_id is NULL)
        on (null >=
-- 1832237385
 (select xxxxxxxx from students3)
              )
      on (ref_3.ttt XOR
-- 1456764098
 ref_1.ttt)
    on (ref_0.xxxxxxxx = ref_2.xxxxxxxx )
where ref_7.student_id2 %
-- 1730888980
 VALUES
-- 895747335
(
    ref_1.ttt)