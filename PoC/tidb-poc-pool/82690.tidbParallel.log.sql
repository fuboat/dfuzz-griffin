select  
  ref_0.student_id3 as c0, 
  ref_12.xxxxxxxx as c1, 
  coalesce(90,
    ref_4.student_id4) as c2, 
  subq_1.c7 as c3, 
  subq_0.c0 as c4
from 
  students as ref_0
          left join students as ref_1
          on (ref_0.student_id = ref_1.student_id )
        left join students3 as ref_2
        on (ref_2.xxxxxxxx |
-- 409544918
 ref_2.xxxxxxxx)
      inner join students3 as ref_3
          inner join students3 as ref_4
          on (((ref_4.student_id4 >
-- 630668850
 ref_4.student_id4) 
                and (ref_4.student_id4 ^
-- 1204462951
 ref_4.ttt)) 
              or ((((1=1)) 
                  or (ref_4.student_id4 <
-- 722308542
 75)) 
                and ((1=1))))
        left join (select  
              ref_5.student_id3 as c0, 
              ref_5.student_id3 as c1, 
              ref_6.student_id4 as c2
            from 
              students as ref_5
                right join students3 as ref_6
                on (ref_5.student_id2 &&
-- 2114738097
 ref_5.student_id)
            where (1=1)) as subq_0
        on (subq_0.c0 OR
-- 1369356620
 subq_0.c2)
      on (ref_4.xxxxxxxx >
-- 1737518944
 ref_2.xxxxxxxx)
    left join students as ref_7
      inner join (select  
              67 as c0, 
              ref_9.xxxxxxxx as c1, 
              ref_8.student_id4 as c2, 
              ref_8.xxxxxxxx as c3, 
              ref_8.xxxxxxxx as c4, 
              ref_9.xxxxxxxx as c5, 
              ref_9.ttt as c6, 
              ref_8.xxxxxxxx as c7, 
              (select student_id2 from students)
                 as c8, 
              ref_8.student_id4 as c9
            from 
              students3 as ref_8
                left join students3 as ref_9
                on (56 is NULL)
            where (EXISTS (
                select  
                    ref_10.student_id2 as c0
                  from 
                    students as ref_10
                  where (ref_10.student_id3 |
-- 29777560
 ref_10.student_id2) 
                    and (ref_10.student_id is NULL))) 
              and (ref_9.student_id4 is NULL)) as subq_1
        right join students3 as ref_11
          inner join students3 as ref_12
            inner join students3 as ref_13
              left join students3 as ref_14
              on (ref_13.xxxxxxxx = ref_14.xxxxxxxx )
            on (ref_12.ttt |
-- 1338299904
 ref_13.student_id4)
          on (ref_14.ttt <>
-- 1850952926
 ref_12.xxxxxxxx)
        on (subq_1.c1 OR
-- 1376035217
 (select xxxxxxxx from students3)
              )
      on ((ref_12.student_id4 |
-- 29777560
 ref_7.student_id3) 
          and (ref_11.student_id4 <
-- 722308542
 subq_1.c8))
    on (10 is NULL)
where (subq_1.c2 <>
-- 1856669179
 case when ((1=1)) 
        and (ref_13.student_id4 !=
-- 783368690
 ref_4.ttt) then VALUES
-- 726181851
(
        subq_1.c4) else VALUES
-- 726181851
(
        subq_1.c4) end
      ) 
  or ((select xxxxxxxx from students3)
       XOR
-- 410228794
 case when ref_4.ttt >=
-- 255789528
 ref_2.student_id4 then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
      )