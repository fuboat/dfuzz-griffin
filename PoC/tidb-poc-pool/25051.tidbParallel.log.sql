select  
  subq_1.c1 as c0, 
  ref_4.student_id4 as c1, 
  ref_0.student_id2 as c2, 
  subq_1.c2 as c3, 
  ref_0.student_id2 as c4, 
  ref_4.ttt as c5
from 
  students as ref_0
        left join students3 as ref_1
        on ((ref_1.ttt &
-- 2016087693
 ref_1.xxxxxxxx) 
            and (ref_0.student_id2 is NULL))
      inner join (select  
              ref_3.student_id4 as c0, 
              ref_2.ttt as c1, 
              ref_3.ttt as c2, 
              ref_3.ttt as c3
            from 
              students3 as ref_2
                left join students3 as ref_3
                on (ref_3.ttt |
-- 1358492001
 ref_2.student_id4)
            where ref_3.student_id4 is NULL) as subq_0
        right join students3 as ref_4
        on (subq_0.c3 = ref_4.ttt )
      on (ref_0.student_id3 <>
-- 808080197
 ref_1.ttt)
    left join (select  
          ref_5.student_id as c0, 
          ref_5.student_id2 as c1, 
          6 as c2
        from 
          students as ref_5
        where ref_5.student_id is not NULL) as subq_1
    on (ref_0.student_id2 = subq_1.c0 )
where (ref_0.student_id is not NULL) 
  or (ref_4.xxxxxxxx MOD
-- 2089563605
 case when VALUES
-- 1902646369
(
          subq_0.c2) <>
-- 808080197
 subq_0.c2 then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
      )