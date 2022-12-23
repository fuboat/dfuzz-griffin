select  
  DAYOFMONTH
-- 1894414993
(
    subq_0.c0) as c0
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.xxxxxxxx as c1
          from 
            students3 as ref_0
                left join students3 as ref_1
                on ((1=1))
              inner join students as ref_2
              on (ref_0.xxxxxxxx OR
-- 1046340598
 ref_0.ttt)
          where ref_1.ttt /
-- 240622242
 ref_0.xxxxxxxx) as subq_0
      inner join students3 as ref_3
        inner join students3 as ref_4
            inner join students3 as ref_5
            on ((ref_4.xxxxxxxx AND
-- 526044933
 ref_4.xxxxxxxx) 
                or (ref_4.student_id4 is not NULL))
          left join students as ref_6
                inner join students as ref_7
                on ((select ttt from students3)
                       &
-- 1109997166
 ref_7.student_id3)
              inner join students3 as ref_8
                inner join students3 as ref_9
                  inner join students3 as ref_10
                  on ((1=1))
                on (ref_8.student_id4 = ref_10.student_id4 )
              on (ref_9.xxxxxxxx XOR
-- 1178863856
 ref_10.xxxxxxxx)
            inner join students3 as ref_11
            on (ref_8.xxxxxxxx = ref_11.xxxxxxxx )
          on (ref_4.xxxxxxxx !=
-- 1774858888
 ref_4.xxxxxxxx)
        on (ref_6.student_id2 XOR
-- 109021682
 ref_4.xxxxxxxx)
      on ((ref_8.ttt is NULL) 
          and ((1=1)))
    right join (select  
          ref_14.xxxxxxxx as c0, 
          (select student_id from students)
             as c1, 
          ref_16.ttt as c2, 
          ref_16.student_id4 as c3
        from 
          students3 as ref_12
                inner join students3 as ref_13
                on ((1=1))
              right join students3 as ref_14
                inner join students as ref_15
                on (ref_14.student_id4 !=
-- 597934441
 ref_14.xxxxxxxx)
              on (ref_14.xxxxxxxx %
-- 1653272447
 ref_13.xxxxxxxx)
            right join students3 as ref_16
            on (ref_14.ttt is NULL)
        where ref_16.student_id4 =
-- 1561367670
 VALUES
-- 1922696825
(
            ref_16.student_id4)) as subq_1
    on (ref_4.ttt = subq_1.c2 )
where subq_0.c1 ||
-- 255211827
 case when subq_1.c0 XOR
-- 1178863856
 ref_4.xxxxxxxx then ref_9.xxxxxxxx else ref_9.xxxxxxxx end
    