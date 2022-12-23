select  
  71 as c0, 
  coalesce(ref_6.ttt,
    ref_8.ttt) as c1, 
  ref_4.student_id4 as c2
from 
  students as ref_0
    inner join students3 as ref_1
            right join students as ref_2
            on (ref_1.xxxxxxxx &
-- 1092186634
 ref_1.ttt)
          left join students as ref_3
          on (ref_1.xxxxxxxx %
-- 589714786
 ref_1.xxxxxxxx)
        inner join students3 as ref_4
            left join students3 as ref_5
            on (ref_5.student_id4 LIKE
-- 1731282077
 ref_5.student_id4)
          right join students3 as ref_6
            inner join students as ref_7
              left join students3 as ref_8
              on (ref_8.xxxxxxxx !=
-- 1575003658
 ref_8.xxxxxxxx)
            on (ref_6.student_id4 = ref_7.student_id )
          on (ref_8.student_id4 OR
-- 1919285430
 ref_8.ttt)
        on (ref_3.student_id2 = ref_6.student_id4 )
      left join students3 as ref_9
      on (ref_4.student_id4 = ref_9.student_id4 )
    on (ref_0.student_id3 = ref_5.student_id4 )
where ((select student_id from students)
       >
-- 1180287895
 ref_8.ttt) 
  or (VALUES
-- 412380163
(
      ref_3.student_id3) ^
-- 935280134
 null)