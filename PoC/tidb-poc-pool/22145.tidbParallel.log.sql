select  
  64 as c0, 
  ref_4.student_id2 as c1, 
  ref_4.student_id3 as c2
from 
  students3 as ref_0
      inner join students3 as ref_1
          inner join students3 as ref_2
            right join students3 as ref_3
            on (ref_2.student_id4 <>
-- 1943327684
 ref_3.xxxxxxxx)
          on ((select ttt from students3)
                 XOR
-- 530498338
 ref_3.ttt)
        left join students as ref_4
        on (ref_1.ttt is not NULL)
      on (ref_0.xxxxxxxx = ref_2.xxxxxxxx )
    inner join (select  
          ref_5.xxxxxxxx as c0, 
          ref_5.student_id4 as c1
        from 
          students3 as ref_5
        where ref_5.ttt >
-- 1896306640
 ref_5.student_id4) as subq_0
    on (ref_0.ttt <>
-- 1776808933
 VALUES
-- 1778818446
(
          subq_0.c1))
where ref_4.student_id2 AND
-- 1679895436
 coalesce(ref_3.xxxxxxxx,
    case when ((select student_id4 from students3)
             &
-- 491705403
 ref_4.student_id3) 
        and (EXISTS (
          select  
              ref_6.student_id2 as c0
            from 
              students as ref_6
            where ref_0.xxxxxxxx is NULL)) then subq_0.c0 else subq_0.c0 end
      )