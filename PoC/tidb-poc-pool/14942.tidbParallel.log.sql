select  
  subq_0.c0 as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_7.student_id3 as c0, 
        ref_8.student_id as c1, 
        24 as c2, 
        ref_10.student_id4 as c3
      from 
        students as ref_0
              inner join students as ref_1
                right join students3 as ref_2
                on (ref_1.student_id2 MOD
-- 1537387453
 ref_1.student_id3)
              on (ref_0.student_id3 = ref_1.student_id )
            left join students as ref_3
              inner join students3 as ref_4
                inner join students3 as ref_5
                on ((1=1))
              on ((ref_5.student_id4 OR
-- 1460097567
 ref_4.xxxxxxxx) 
                  and (ref_3.student_id3 =
-- 1333303590
 ref_4.xxxxxxxx))
            on (ref_2.xxxxxxxx <
-- 310123202
 ref_4.xxxxxxxx)
          right join students as ref_6
                inner join students as ref_7
                on (null >=
-- 1688156489
 null)
              inner join students as ref_8
                inner join students3 as ref_9
                on (ref_9.ttt !=
-- 990784207
 ref_9.ttt)
              on (ref_6.student_id = ref_8.student_id )
            right join students3 as ref_10
            on (ref_10.student_id4 %
-- 1735477699
 ref_6.student_id2)
          on (ref_7.student_id is NULL)
      where ref_9.xxxxxxxx OR
-- 2055825325
 ref_4.xxxxxxxx) as subq_0
where VALUES
-- 282222754
(
    subq_0.c1) LIKE
-- 2126925575
 subq_0.c1