select  
  ref_9.student_id2 as c0, 
  ref_5.ttt as c1, 
  ref_5.student_id4 as c2, 
  ref_4.student_id3 as c3
from 
  students3 as ref_0
        inner join students3 as ref_1
            left join students3 as ref_2
                right join students3 as ref_3
                on (ref_3.ttt >
-- 846942590
 ref_3.student_id4)
              right join students as ref_4
              on (ref_2.ttt OR
-- 1874799051
 89)
            on (ref_4.student_id =
-- 719346228
 null)
          inner join students3 as ref_5
            left join students as ref_6
                inner join students as ref_7
                on (null >=
-- 110613202
 null)
              inner join students as ref_8
                  inner join students as ref_9
                  on (ref_9.student_id3 =
-- 1389867269
 (select xxxxxxxx from students3)
                        )
                inner join students as ref_10
                on (((select ttt from students3)
                         XOR
-- 159473059
 ref_9.student_id2) 
                    or ((select xxxxxxxx from students3)
                         LIKE
-- 733053144
 ref_8.student_id2))
              on (ref_7.student_id MOD
-- 1717226057
 (select xxxxxxxx from students3)
                    )
            on (ref_5.student_id4 = ref_10.student_id )
          on (ref_5.student_id4 MOD
-- 1717226057
 ref_5.xxxxxxxx)
        on (ref_0.xxxxxxxx <>
-- 1057467587
 ref_0.xxxxxxxx)
      right join students as ref_11
      on (((select ttt from students3)
               LIKE
-- 1812282134
 ref_4.student_id3) 
          or (ref_2.xxxxxxxx ||
-- 1646478179
 ref_2.ttt))
    left join students3 as ref_12
    on (ref_2.ttt = ref_12.ttt )
where ref_2.student_id4 OR
-- 1112720090
 VALUES
-- 782630773
(
    ref_9.student_id)