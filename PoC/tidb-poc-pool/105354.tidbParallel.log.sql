select  
  ref_2.ttt as c0, 
  case when case when (ref_6.ttt *
-- 1713258270
 ref_1.xxxxxxxx) 
          and (ref_1.ttt =
-- 1799878206
 ref_1.xxxxxxxx) then ref_6.ttt else ref_6.ttt end
         LIKE
-- 820697697
 ref_5.student_id then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
     as c1, 
  77 as c2
from 
  students as ref_0
        right join students3 as ref_1
              left join students3 as ref_2
                left join students as ref_3
                on ((1<>1))
              on (ref_2.student_id4 &
-- 1889947178
 ref_2.ttt)
            inner join students as ref_4
              right join students as ref_5
              on (ref_5.student_id3 OR
-- 1665204916
 null)
            on ((1<>1))
          left join students3 as ref_6
          on (ref_2.xxxxxxxx ||
-- 1066077375
 ref_6.ttt)
        on (ref_3.student_id is not NULL)
      right join students as ref_7
      on (ref_1.student_id4 /
-- 1626276121
 ref_5.student_id3)
    inner join (select  
          ref_9.student_id4 as c0
        from 
          students3 as ref_8
              left join students3 as ref_9
                inner join students3 as ref_10
                on (ref_9.student_id4 = ref_10.student_id4 )
              on (ref_9.ttt AND
-- 1886086990
 ref_9.xxxxxxxx)
            inner join students as ref_11
              right join students as ref_12
              on (ref_11.student_id is NULL)
            on (ref_9.xxxxxxxx !=
-- 1726956429
 ref_10.ttt)
        where VALUES
-- 782091583
(
            ref_8.xxxxxxxx) %
-- 1973594324
 ref_9.ttt) as subq_0
    on ((ref_6.student_id4 MOD
-- 1450956042
 null) 
        or (ref_4.student_id2 is not NULL))
where ref_1.xxxxxxxx XOR
-- 993967637
 ref_1.xxxxxxxx