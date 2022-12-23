select  
  ref_1.student_id4 as c0, 
  coalesce(ref_4.student_id,
    ref_5.student_id3) as c1, 
  ref_5.student_id as c2, 
  ref_5.student_id3 as c3, 
  ref_0.student_id as c4, 
  ref_7.student_id3 as c5, 
  atan
-- 1723250839
(
    ref_13.xxxxxxxx,
    ref_11.student_id3) as c6
from 
  students as ref_0
      inner join students3 as ref_1
          inner join students as ref_2
            left join students3 as ref_3
                inner join students as ref_4
                on (ref_3.xxxxxxxx OR
-- 22438616
 ref_3.ttt)
              left join students as ref_5
              on (ref_3.ttt &
-- 888959006
 null)
            on (ref_2.student_id2 = ref_4.student_id )
          on ((1<>1))
        inner join (select  
              ref_6.student_id4 as c0, 
              ref_6.ttt as c1, 
              ref_6.student_id4 as c2, 
              43 as c3, 
              ref_6.ttt as c4
            from 
              students3 as ref_6
            where ref_6.ttt >
-- 1874847582
 ref_6.xxxxxxxx) as subq_0
        on (ref_4.student_id = subq_0.c0 )
      on (ref_1.ttt %
-- 820262674
 ref_4.student_id3)
    right join students as ref_7
          right join students as ref_8
              inner join students3 as ref_9
                inner join students3 as ref_10
                on (ref_10.student_id4 is NULL)
              on (ref_10.xxxxxxxx &
-- 41429801
 (select student_id4 from students3)
                    )
            left join students as ref_11
            on ((1=1))
          on ((ref_10.ttt *
-- 626385313
 ref_9.student_id4) 
              and ((select xxxxxxxx from students3)
                   &
-- 825234944
 ref_9.xxxxxxxx))
        inner join students as ref_12
        on ((1<>1))
      inner join students3 as ref_13
      on (ref_7.student_id3 <>
-- 1911257971
 ref_10.xxxxxxxx)
    on (ref_11.student_id2 MOD
-- 1546711646
 ref_4.student_id2)
where VALUES
-- 878762090
(
    ref_3.ttt) %
-- 1644693634
 case when (1<>1) then ref_1.ttt else ref_1.ttt end
    