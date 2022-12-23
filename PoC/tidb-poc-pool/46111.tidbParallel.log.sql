select  
  ref_0.xxxxxxxx as c0
from 
  students3 as ref_0
where EXISTS (
  select  
      ref_5.student_id4 as c0, 
      ref_4.xxxxxxxx as c1, 
      ref_0.ttt as c2
    from 
      students3 as ref_1
            inner join students as ref_2
            on (ref_1.student_id4 =
-- 1070575321
 ref_1.ttt)
          right join students as ref_3
          on (ref_1.ttt <>
-- 937370163
 ref_0.xxxxxxxx)
        left join students3 as ref_4
          left join students3 as ref_5
            right join students3 as ref_6
                left join students3 as ref_7
                on (ref_6.xxxxxxxx = ref_7.xxxxxxxx )
              inner join students3 as ref_8
                right join students as ref_9
                on ((((1<>1)) 
                      or (ref_0.xxxxxxxx LIKE
-- 1503885238
 ref_9.student_id)) 
                    and ((ref_0.ttt ||
-- 524133589
 ref_0.xxxxxxxx) 
                      and ((select xxxxxxxx from students3)
                           &
-- 1749698586
 ref_8.student_id4)))
              on (ref_7.xxxxxxxx = ref_8.xxxxxxxx )
            on (ref_7.ttt <=
-- 1447267605
 ref_8.xxxxxxxx)
          on (72 >=
-- 1277849958
 ref_7.xxxxxxxx)
        on ((1=1))
    where VALUES
-- 1189852888
(
        ref_5.xxxxxxxx) LIKE
-- 1974806403
 ref_2.student_id)