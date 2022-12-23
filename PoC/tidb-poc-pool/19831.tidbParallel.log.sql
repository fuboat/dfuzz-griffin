select  
  ref_7.student_id4 as c0, 
  subq_0.c6 as c1, 
  ref_7.student_id4 as c2, 
  case when subq_0.c2 <>
-- 1570784101
 subq_0.c3 then subq_0.c3 else subq_0.c3 end
     as c3, 
  coalesce(ref_7.ttt,
    ref_7.ttt) as c4, 
  ref_7.xxxxxxxx as c5
from 
  (select  
          ref_2.xxxxxxxx as c0, 
          ref_5.xxxxxxxx as c1, 
          ref_4.ttt as c2, 
          92 as c3, 
          ref_6.student_id4 as c4, 
          case when ref_4.xxxxxxxx %
-- 1972740481
 ref_4.xxxxxxxx then 47 else 47 end
             as c5, 
          ref_0.student_id3 as c6, 
          ref_1.student_id2 as c7, 
          ref_1.student_id3 as c8, 
          json_object
-- 1486913209
(
            ref_4.xxxxxxxx,
            ref_0.student_id) as c9
        from 
          students as ref_0
                left join students as ref_1
                on (ref_0.student_id3 = ref_1.student_id )
              right join students3 as ref_2
                left join students as ref_3
                on (ref_3.student_id3 !=
-- 2138010661
 ref_2.student_id4)
              on (ref_2.xxxxxxxx %
-- 696739071
 ref_1.student_id)
            inner join students3 as ref_4
                right join students3 as ref_5
                on (ref_4.ttt &&
-- 141399827
 ref_5.xxxxxxxx)
              inner join students3 as ref_6
              on (ref_4.xxxxxxxx OR
-- 1712378612
 ref_6.ttt)
            on (ref_2.ttt = ref_6.ttt )
        where ref_6.ttt >=
-- 290872056
 VALUES
-- 881982869
(
            ref_0.student_id2)) as subq_0
    inner join students3 as ref_7
    on (nullif(subq_0.c3,
          subq_0.c5) >=
-- 1384011079
 case when (ref_7.student_id4 is NULL) 
            or ((1=1)) then subq_0.c4 else subq_0.c4 end
          )
where subq_0.c2 AND
-- 249322792
 subq_0.c1