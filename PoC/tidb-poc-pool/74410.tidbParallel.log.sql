select  
  ref_7.student_id3 as c0, 
  ref_2.xxxxxxxx as c1, 
  (select student_id3 from students)
     as c2, 
  ref_1.student_id2 as c3, 
  ref_3.student_id4 as c4, 
  ref_0.student_id4 as c5, 
  (select student_id from students)
     as c6, 
  (select student_id3 from students)
     as c7
from 
  students3 as ref_0
            right join students as ref_1
            on (ref_0.ttt %
-- 608413784
 ref_0.xxxxxxxx)
          inner join students3 as ref_2
            left join students3 as ref_3
            on (ref_3.xxxxxxxx is not NULL)
          on (ref_1.student_id3 = ref_2.student_id4 )
        right join (select  
                56 as c0, 
                ref_5.ttt as c1, 
                ref_4.student_id2 as c2, 
                ref_5.xxxxxxxx as c3
              from 
                students as ref_4
                  inner join students3 as ref_5
                  on (ref_5.xxxxxxxx MOD
-- 1369602726
 ref_5.ttt)
              where EXISTS (
                select  
                    ref_5.xxxxxxxx as c0, 
                    ref_6.student_id2 as c1, 
                    ref_5.ttt as c2, 
                    ref_4.student_id as c3, 
                    ref_6.student_id as c4, 
                    ref_5.student_id4 as c5
                  from 
                    students as ref_6
                  where (ref_5.ttt MOD
-- 1941690360
 ref_5.ttt) 
                    or (67 ^
-- 40610537
 ref_4.student_id))) as subq_0
          inner join students as ref_7
          on (subq_0.c2 = ref_7.student_id )
        on (ref_1.student_id3 is not NULL)
      left join students as ref_8
          right join students3 as ref_9
            inner join students as ref_10
            on ((ref_10.student_id3 %
-- 412776091
 ref_10.student_id) 
                and (ref_10.student_id2 >
-- 292218004
 ref_9.ttt))
          on ((ref_10.student_id3 &&
-- 1610120709
 ref_9.xxxxxxxx) 
              or (ref_9.ttt &&
-- 1330573317
 ref_9.ttt))
        right join students3 as ref_11
        on (ref_9.ttt >
-- 846942590
 (select student_id4 from students3)
              )
      on (ref_3.xxxxxxxx *
-- 2142757034
 ref_2.ttt)
    inner join students3 as ref_12
    on (ref_0.student_id4 is NULL)
where ref_0.xxxxxxxx MOD
-- 564325578
 VALUES
-- 1851329519
(
    ref_1.student_id2)