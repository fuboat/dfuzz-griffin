select  
  subq_0.c0 as c0
from 
  (select  
        ref_5.ttt as c0, 
        ref_4.student_id3 as c1, 
        ref_0.student_id3 as c2, 
        ref_0.student_id3 as c3, 
        ref_2.xxxxxxxx as c4, 
        ref_5.student_id4 as c5, 
        ref_5.student_id4 as c6, 
        case when ref_2.ttt <>
-- 1716238900
 (select xxxxxxxx from students3)
               then ref_4.student_id3 else ref_4.student_id3 end
           as c7, 
        ref_4.student_id3 as c8, 
        ref_2.ttt as c9, 
        ref_1.student_id4 as c10, 
        ref_4.student_id3 as c11, 
        JSON_EXTRACT
-- 1302094360
(
          ref_1.ttt,
          (select ttt from students3)
            ) as c12
      from 
        students as ref_0
              left join students3 as ref_1
              on (ref_1.ttt <=
-- 364182455
 ref_1.ttt)
            inner join students3 as ref_2
            on (ref_2.ttt ||
-- 662084503
 ref_0.student_id)
          right join students as ref_3
            left join students as ref_4
              right join students3 as ref_5
              on (ref_5.xxxxxxxx MOD
-- 1677552320
 ref_5.xxxxxxxx)
            on (ref_4.student_id is NULL)
          on (ref_2.ttt AND
-- 430577121
 ref_4.student_id)
      where ref_0.student_id2 is NULL) as subq_0
where VALUES
-- 1469171978
(
    subq_0.c4) LIKE
-- 192470886
 subq_0.c4