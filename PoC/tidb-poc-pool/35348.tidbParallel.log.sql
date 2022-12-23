select  
  RIGHT
-- 94097161
(
    ref_4.xxxxxxxx,
    subq_1.c2) as c0, 
  nullif(ref_2.student_id3,
    subq_0.c0) as c1, 
  23 as c2, 
  subq_1.c2 as c3
from 
  students3 as ref_0
        inner join students as ref_1
          inner join students as ref_2
          on (ref_1.student_id3 *
-- 2077486715
 (select ttt from students3)
                )
        on (ref_0.ttt ||
-- 1965421244
 ref_2.student_id3)
      right join (select  
              ref_3.student_id4 as c0, 
              ref_3.student_id4 as c1, 
              ref_3.student_id4 as c2, 
              ref_3.student_id4 as c3
            from 
              students3 as ref_3
            where ref_3.student_id4 AND
-- 1671294892
 ref_3.ttt) as subq_0
        left join students3 as ref_4
        on (ref_4.ttt is NULL)
      on (ref_1.student_id = subq_0.c0 )
    inner join students3 as ref_5
        left join students3 as ref_6
        on (ref_5.student_id4 AND
-- 474613996
 ref_6.student_id4)
      left join (select  
            ref_7.xxxxxxxx as c0, 
            ref_7.ttt as c1, 
            ref_7.xxxxxxxx as c2, 
            ref_7.student_id4 as c3, 
            ref_7.xxxxxxxx as c4
          from 
            students3 as ref_7
          where ref_7.student_id4 !=
-- 1365180540
 ref_7.student_id4) as subq_1
      on (subq_1.c0 =
-- 1414829150
 ref_6.ttt)
    on (ref_2.student_id2 = subq_1.c3 )
where ref_5.xxxxxxxx *
-- 116087764
 VALUES
-- 395738724
(
    subq_1.c2)