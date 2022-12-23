select  
  ref_5.student_id4 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  (select  
              ref_0.student_id as c0
            from 
              students as ref_0
            where ref_0.student_id is not NULL) as subq_0
        left join students3 as ref_1
              left join students as ref_2
              on (ref_2.student_id ^
-- 138945954
 ref_2.student_id2)
            inner join students3 as ref_3
            on (ref_2.student_id2 is not NULL)
          left join students3 as ref_4
            right join students3 as ref_5
            on (ref_4.ttt ||
-- 1744525937
 ref_5.xxxxxxxx)
          on (ref_4.xxxxxxxx OR
-- 334390700
 ref_3.student_id4)
        on ((1=1))
      left join students as ref_6
        inner join (select  
                ref_7.student_id4 as c0, 
                ref_7.ttt as c1, 
                ref_7.student_id4 as c2, 
                (select xxxxxxxx from students3)
                   as c3, 
                ref_7.student_id4 as c4, 
                ref_7.student_id4 as c5, 
                ref_7.ttt as c6, 
                ref_7.xxxxxxxx as c7
              from 
                students3 as ref_7
              where ref_7.student_id4 OR
-- 574042597
 ref_7.ttt) as subq_1
          inner join students3 as ref_8
          on (ref_8.ttt ||
-- 1744525937
 subq_1.c3)
        on (EXISTS (
            select  
                92 as c0
              from 
                students as ref_9
              where (1<>1)))
      on (ref_5.student_id4 = ref_8.student_id4 )
    left join (select  
          5 as c0, 
          21 as c1, 
          ref_12.ttt as c2, 
          ref_14.xxxxxxxx as c3, 
          ref_14.student_id4 as c4, 
          ref_13.student_id3 as c5, 
          ref_11.student_id2 as c6, 
          ref_14.ttt as c7, 
          (select student_id from students)
             as c8, 
          ref_11.student_id as c9, 
          ref_12.xxxxxxxx as c10
        from 
          students as ref_10
            inner join students as ref_11
                right join students3 as ref_12
                  inner join students as ref_13
                  on (ref_12.ttt =
-- 2118727711
 ref_13.student_id2)
                on (ref_12.ttt is not NULL)
              right join students3 as ref_14
              on (ref_11.student_id = ref_14.student_id4 )
            on ((1<>1))
        where VALUES
-- 789346735
(
            ref_11.student_id2) ||
-- 1872643733
 ATAN2
-- 1452959232
(
            (select student_id from students)
              ,
            ref_12.xxxxxxxx)) as subq_2
    on (case when EXISTS (
            select  
                67 as c0, 
                ref_6.student_id3 as c1, 
                (select student_id4 from students3)
                   as c2, 
                ref_8.xxxxxxxx as c3, 
                ref_3.ttt as c4, 
                ref_2.student_id3 as c5, 
                subq_0.c0 as c6, 
                ref_6.student_id3 as c7, 
                ref_1.ttt as c8, 
                subq_2.c8 as c9
              from 
                students3 as ref_15
              where (1<>1)) then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
           !=
-- 1482437079
 subq_2.c3)
where INET_ATON
-- 1326943192
(
    ref_4.xxxxxxxx) &
-- 1633066900
 case when ref_5.student_id4 is not NULL then subq_1.c6 else subq_1.c6 end
    