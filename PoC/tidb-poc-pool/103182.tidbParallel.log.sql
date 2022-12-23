select  
  ref_6.student_id2 as c0
from 
  (select  
              ref_0.student_id2 as c0, 
              ref_1.student_id4 as c1
            from 
              students as ref_0
                inner join students3 as ref_1
                on ((((ref_1.xxxxxxxx LIKE
-- 660231636
 ref_1.xxxxxxxx) 
                        and (((select student_id from students)
                               is not NULL) 
                          or (ref_0.student_id >
-- 1221005857
 ref_0.student_id2))) 
                      or (ref_1.ttt >
-- 37100227
 ref_1.xxxxxxxx)) 
                    and (ref_1.ttt ||
-- 2105168386
 ref_1.ttt))
            where (1=1)) as subq_0
        left join students as ref_2
        on (ref_2.student_id3 ^
-- 1997343155
 null)
      left join students3 as ref_3
      on ((((1=1)) 
            or (ref_3.student_id4 is not NULL)) 
          or (ref_3.xxxxxxxx OR
-- 2131390628
 subq_0.c0))
    inner join students3 as ref_4
        inner join students as ref_5
          left join students as ref_6
            left join students3 as ref_7
            on (ref_7.ttt OR
-- 1861426567
 ref_6.student_id)
          on (ref_6.student_id3 XOR
-- 1948641364
 ref_7.student_id4)
        on (ref_5.student_id2 %
-- 360140678
 ref_7.ttt)
      right join students as ref_8
              left join students3 as ref_9
                right join students as ref_10
                on (ref_9.xxxxxxxx <
-- 838293456
 ref_9.ttt)
              on (ref_8.student_id2 is not NULL)
            right join students3 as ref_11
            on (ref_8.student_id3 >=
-- 1178328378
 ref_11.ttt)
          left join (select  
                ref_12.ttt as c0, 
                ref_12.ttt as c1, 
                35 as c2, 
                ref_12.student_id4 as c3, 
                ref_12.ttt as c4, 
                ref_12.ttt as c5, 
                ref_12.xxxxxxxx as c6, 
                ref_12.ttt as c7, 
                ref_12.xxxxxxxx as c8, 
                ref_12.ttt as c9, 
                ref_12.ttt as c10, 
                (select student_id2 from students)
                   as c11, 
                ref_12.ttt as c12, 
                ref_12.ttt as c13, 
                ref_12.ttt as c14, 
                ref_12.xxxxxxxx as c15, 
                ref_12.ttt as c16, 
                ref_12.ttt as c17, 
                ref_12.student_id4 as c18, 
                ref_12.ttt as c19, 
                ref_12.ttt as c20, 
                83 as c21, 
                ref_12.xxxxxxxx as c22, 
                ref_12.xxxxxxxx as c23, 
                ref_12.xxxxxxxx as c24, 
                ref_12.xxxxxxxx as c25, 
                ref_12.xxxxxxxx as c26, 
                ref_12.xxxxxxxx as c27, 
                ref_12.ttt as c28, 
                ref_12.student_id4 as c29, 
                ref_12.ttt as c30, 
                ref_12.xxxxxxxx as c31, 
                ref_12.student_id4 as c32
              from 
                students3 as ref_12
              where ref_12.ttt is NULL) as subq_1
          on (ref_9.student_id4 = subq_1.c2 )
        left join students3 as ref_13
        on (ref_9.ttt = ref_13.ttt )
      on (ref_11.xxxxxxxx <
-- 838293456
 subq_1.c13)
    on (ref_9.xxxxxxxx XOR
-- 2103995154
 ref_5.student_id3)
where (ref_9.xxxxxxxx <
-- 1700684580
 subq_0.c1) 
  or (VALUES
-- 1244390402
(
      subq_1.c15) /
-- 273683402
 subq_1.c4)