select  
  ref_0.xxxxxxxx as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  ref_0.student_id4 as c3, 
  subq_0.c0 as c4, 
  ref_0.xxxxxxxx as c5
from 
  students3 as ref_0
    inner join (select  
          ref_1.ttt as c0, 
          ref_4.student_id4 as c1, 
          ref_1.xxxxxxxx as c2
        from 
          students3 as ref_1
              right join students3 as ref_2
              on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
            right join students as ref_3
                inner join students3 as ref_4
                on (ref_4.xxxxxxxx %
-- 1835707304
 ref_4.xxxxxxxx)
              right join students3 as ref_5
              on (ref_4.xxxxxxxx is not NULL)
            on (ref_1.ttt = ref_5.ttt )
        where VALUES
-- 1683085845
(
            ref_3.student_id2) /
-- 1164089636
 ref_2.ttt) as subq_0
    on ((select xxxxxxxx from students3)
           LIKE
-- 1274307021
 ref_0.ttt)
where EXISTS (
  select  
      ref_10.student_id4 as c0, 
      ref_8.student_id4 as c1, 
      100 as c2
    from 
      students as ref_6
            left join students as ref_7
            on (ref_6.student_id3 = ref_7.student_id )
          right join students3 as ref_8
              left join students3 as ref_9
              on (ref_8.student_id4 is not NULL)
            inner join students3 as ref_10
            on (ref_9.ttt /
-- 1103762797
 ref_10.student_id4)
          on (ref_8.student_id4 >
-- 1204070909
 subq_0.c2)
        left join students as ref_11
        on (ref_7.student_id = ref_11.student_id )
    where ref_8.xxxxxxxx <
-- 1564682684
 case when (ref_9.xxxxxxxx is NULL) 
          and (ref_9.xxxxxxxx ^
-- 1610060798
 ref_8.ttt) then ref_6.student_id else ref_6.student_id end
        )