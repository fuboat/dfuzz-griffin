select  
  ref_4.student_id3 as c0, 
  ref_4.student_id3 as c1, 
  coalesce(ref_4.student_id2,
    ref_4.student_id2) as c2, 
  ref_7.ttt as c3, 
  subq_0.c4 as c4
from 
  (select  
          6 as c0, 
          ref_0.student_id as c1, 
          ref_1.ttt as c2, 
          ref_1.ttt as c3, 
          ref_0.student_id3 as c4
        from 
          students as ref_0
            left join students3 as ref_1
            on (ref_1.xxxxxxxx %
-- 417023023
 ref_0.student_id3)
        where ref_1.ttt ||
-- 419237027
 (select student_id from students)
            ) as subq_0
    right join (select  
            ref_2.ttt as c0
          from 
            students3 as ref_2
          where (ref_2.student_id4 &
-- 456959710
 ref_2.ttt) 
            or (ref_2.xxxxxxxx <>
-- 245553303
 ref_2.student_id4)) as subq_1
      left join students3 as ref_3
        right join students as ref_4
          right join students3 as ref_5
            left join students as ref_6
              left join students3 as ref_7
              on ((ref_7.xxxxxxxx <=
-- 2005385391
 ref_7.ttt) 
                  or ((1=1)))
            on (ref_7.student_id4 ||
-- 1638401657
 ref_7.ttt)
          on ((1<>1))
        on (ref_7.ttt &
-- 201412843
 ref_3.xxxxxxxx)
      on (subq_1.c0 = ref_7.ttt )
    on (subq_0.c2 ^
-- 1003518947
 ref_5.student_id4)
where subq_0.c3 /
-- 1676267480
 VALUES
-- 174256678
(
    ref_7.student_id4)