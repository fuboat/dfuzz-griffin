select  
  COT
-- 807091455
(
    case when subq_0.c8 XOR
-- 1531673052
 subq_0.c11 then ref_4.student_id3 else ref_4.student_id3 end
      ) as c0, 
  ref_9.xxxxxxxx as c1
from 
  students3 as ref_0
      left join students3 as ref_1
              left join students3 as ref_2
                left join students3 as ref_3
                on (ref_2.student_id4 = ref_3.student_id4 )
              on (ref_3.xxxxxxxx is not NULL)
            inner join students as ref_4
            on (ref_3.student_id4 = ref_4.student_id )
          inner join students3 as ref_5
          on ((ref_3.student_id4 =
-- 655296118
 ref_2.xxxxxxxx) 
              and (ref_3.xxxxxxxx |
-- 324295909
 ref_5.student_id4))
        right join students as ref_6
                inner join students as ref_7
                on ((select student_id4 from students3)
                       %
-- 344648820
 (select xxxxxxxx from students3)
                      )
              left join students3 as ref_8
              on ((1<>1))
            inner join students3 as ref_9
              inner join students as ref_10
                inner join students3 as ref_11
                on ((select student_id4 from students3)
                       !=
-- 1360170055
 ref_10.student_id)
              on (ref_9.xxxxxxxx XOR
-- 2015300301
 ref_9.ttt)
            on (ref_7.student_id = ref_11.student_id4 )
          left join students3 as ref_12
          on (ref_7.student_id2 is not NULL)
        on (ref_8.xxxxxxxx OR
-- 919051904
 ref_2.xxxxxxxx)
      on (ref_0.ttt = ref_8.ttt )
    right join (select  
          ref_14.student_id4 as c0, 
          ref_14.ttt as c1, 
          ref_13.xxxxxxxx as c2, 
          ref_14.ttt as c3, 
          ref_13.ttt as c4, 
          ref_14.xxxxxxxx as c5, 
          ref_13.xxxxxxxx as c6, 
          (select student_id2 from students)
             as c7, 
          ref_14.xxxxxxxx as c8, 
          ref_13.ttt as c9, 
          31 as c10, 
          ref_13.xxxxxxxx as c11, 
          ref_14.xxxxxxxx as c12, 
          ref_14.ttt as c13, 
          ref_13.ttt as c14, 
          ref_14.ttt as c15, 
          ref_13.student_id4 as c16, 
          ref_13.xxxxxxxx as c17
        from 
          students3 as ref_13
            inner join students3 as ref_14
            on (ref_13.ttt <
-- 1196986752
 (select ttt from students3)
                  )
        where (ref_14.ttt ^
-- 772232728
 (select xxxxxxxx from students3)
              ) 
          and ((1=1))) as subq_0
    on (((select student_id4 from students3)
             %
-- 865529339
 subq_0.c15) 
        or (case when ref_11.ttt |
-- 1533422750
 subq_0.c13 then subq_0.c7 else subq_0.c7 end
             is NULL))
where (subq_0.c6 *
-- 290283398
 VALUES
-- 723163331
(
      subq_0.c9)) 
  or (subq_0.c0 &&
-- 1934946106
 case when ref_11.xxxxxxxx |
-- 1838059441
 subq_0.c6 then ref_3.ttt else ref_3.ttt end
      )