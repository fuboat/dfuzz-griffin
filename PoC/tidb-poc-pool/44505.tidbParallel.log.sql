select  
  ref_5.xxxxxxxx as c0, 
  ref_7.student_id2 as c1, 
  ref_3.student_id2 as c2, 
  ref_2.student_id4 as c3, 
  ref_5.student_id4 as c4
from 
  students as ref_0
        inner join (select  
              72 as c0, 
              ref_1.student_id2 as c1
            from 
              students as ref_1
            where ref_1.student_id is NULL) as subq_0
        on (((select ttt from students3)
                 XOR
-- 1861426567
 null) 
            and ((null OR
-- 718191779
 ref_0.student_id2) 
              and (ref_0.student_id2 |
-- 1355136414
 ref_0.student_id3)))
      left join students3 as ref_2
        inner join students as ref_3
          right join students3 as ref_4
                left join students3 as ref_5
                on (ref_4.xxxxxxxx AND
-- 662177809
 ref_5.student_id4)
              inner join students3 as ref_6
              on ((1<>1))
            right join students as ref_7
            on (ref_6.student_id4 AND
-- 295684475
 ref_4.xxxxxxxx)
          on (ref_7.student_id is NULL)
        on (ref_5.xxxxxxxx XOR
-- 58974267
 ref_4.ttt)
      on (80 is not NULL)
    right join students3 as ref_8
    on (ref_5.xxxxxxxx >=
-- 127011757
 ref_4.student_id4)
where LAST_INSERT_ID
-- 2058870710
(
    ref_7.student_id3) ^
-- 1498921849
 JSON_QUOTE
-- 847669294
(
    case when ref_0.student_id2 AND
-- 295684475
 ref_5.xxxxxxxx then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
      )