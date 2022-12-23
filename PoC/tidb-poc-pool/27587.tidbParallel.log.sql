select  
  ref_4.ttt as c0, 
  ref_4.ttt as c1, 
  case when subq_1.c1 is NULL then ref_3.ttt else ref_3.ttt end
     as c2
from 
  (select  
            79 as c0, 
            ref_2.ttt as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_2.student_id4 as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_0.student_id2 as c5, 
            ref_2.ttt as c6, 
            ref_0.student_id3 as c7
          from 
            students as ref_0
              right join students3 as ref_1
                right join students3 as ref_2
                on (ref_1.ttt = ref_2.ttt )
              on (ref_0.student_id2 &&
-- 1610120709
 ref_2.xxxxxxxx)
          where ref_2.ttt <>
-- 1776808933
 ref_2.student_id4) as subq_0
      left join students3 as ref_3
        right join students3 as ref_4
        on (ref_4.ttt <
-- 1395235128
 ref_4.ttt)
      on (subq_0.c0 !=
-- 1365180540
 subq_0.c3)
    inner join (select  
          ref_5.student_id4 as c0, 
          ref_5.xxxxxxxx as c1, 
          ref_5.xxxxxxxx as c2, 
          ref_5.student_id4 as c3, 
          29 as c4, 
          65 as c5, 
          ref_5.student_id4 as c6, 
          60 as c7, 
          ref_5.ttt as c8
        from 
          students3 as ref_5
        where (ref_5.xxxxxxxx <>
-- 995706887
 ref_5.xxxxxxxx) 
          or (ref_5.ttt is not NULL)) as subq_1
    on (ref_4.xxxxxxxx = subq_1.c1 )
where VALUES
-- 681678003
(
    ref_4.ttt) %
-- 1131176229
 subq_1.c3