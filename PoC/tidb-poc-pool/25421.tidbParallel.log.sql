select  
  subq_2.c27 as c0
from 
  (select  
          ref_3.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
            left join students3 as ref_1
              inner join students as ref_2
                right join students3 as ref_3
                on (ref_2.student_id is not NULL)
              on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
            on (ref_0.xxxxxxxx = ref_3.xxxxxxxx )
        where ref_0.ttt &
-- 939819582
 ref_3.ttt) as subq_0
    left join students as ref_4
          inner join students as ref_5
          on (ref_4.student_id3 XOR
-- 1899058025
 ref_5.student_id2)
        left join (select  
              ref_6.student_id3 as c0, 
              ref_6.student_id2 as c1, 
              ref_6.student_id2 as c2, 
              ref_7.student_id as c3, 
              ref_7.student_id2 as c4, 
              ref_7.student_id as c5, 
              ref_6.student_id3 as c6, 
              ref_7.student_id3 as c7, 
              ref_7.student_id3 as c8
            from 
              students as ref_6
                left join students as ref_7
                on ((1=1))
            where (89 ||
-- 1646478179
 (select ttt from students3)
                  ) 
              and ((select ttt from students3)
                   XOR
-- 1353436873
 null)) as subq_1
        on (subq_1.c0 is NULL)
      right join (select  
                ref_9.xxxxxxxx as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_9.ttt as c2, 
                ref_8.ttt as c3, 
                ref_8.xxxxxxxx as c4, 
                ref_8.xxxxxxxx as c5, 
                ref_9.ttt as c6, 
                ref_8.xxxxxxxx as c7, 
                ref_9.ttt as c8, 
                ref_9.ttt as c9, 
                ref_8.xxxxxxxx as c10, 
                ref_9.student_id4 as c11, 
                (select student_id3 from students)
                   as c12, 
                79 as c13, 
                ref_8.ttt as c14, 
                ref_9.student_id4 as c15, 
                ref_9.xxxxxxxx as c16, 
                ref_8.student_id4 as c17, 
                ref_9.student_id4 as c18, 
                ref_9.student_id4 as c19, 
                (select xxxxxxxx from students3)
                   as c20, 
                ref_9.xxxxxxxx as c21, 
                ref_8.student_id4 as c22, 
                ref_8.student_id4 as c23, 
                ref_9.xxxxxxxx as c24, 
                ref_8.student_id4 as c25, 
                ref_9.student_id4 as c26, 
                ref_9.ttt as c27, 
                82 as c28, 
                (select student_id3 from students)
                   as c29, 
                ref_9.student_id4 as c30, 
                ref_9.ttt as c31
              from 
                students3 as ref_8
                  left join students3 as ref_9
                  on (((1=1)) 
                      and (ref_8.student_id4 is not NULL))
              where ref_8.ttt ||
-- 431530126
 ref_8.student_id4) as subq_2
          left join students3 as ref_10
            right join students3 as ref_11
              right join students as ref_12
              on (ref_11.student_id4 /
-- 2103318776
 ref_11.xxxxxxxx)
            on (ref_10.xxxxxxxx =
-- 1414647625
 ref_10.student_id4)
          on (ref_11.xxxxxxxx *
-- 2142757034
 subq_2.c31)
        inner join students as ref_13
        on ((1=1))
      on (subq_2.c10 LIKE
-- 1780172261
 (select xxxxxxxx from students3)
            )
    on (((1=1)) 
        or (subq_2.c17 ^
-- 1905241081
 subq_2.c16))
where round
-- 169267667
(
    VALUES
-- 998171884
(
      ref_13.student_id3),
    subq_2.c29) is NULL