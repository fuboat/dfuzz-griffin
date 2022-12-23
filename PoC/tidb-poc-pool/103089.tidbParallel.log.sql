select  
  ref_4.student_id4 as c0, 
  case when ref_12.student_id2 is not NULL then ref_11.student_id else ref_11.student_id end
     as c1, 
  ref_3.student_id3 as c2, 
  ref_11.student_id3 as c3, 
  ref_8.xxxxxxxx as c4, 
  ref_11.student_id2 as c5, 
  subq_1.c2 as c6, 
  subq_1.c2 as c7, 
  ref_1.student_id2 as c8, 
  ref_10.student_id3 as c9, 
  subq_1.c1 as c10, 
  case when (1=1) then subq_0.c3 else subq_0.c3 end
     as c11, 
  ref_1.student_id2 as c12
from 
  students3 as ref_0
        right join students as ref_1
            left join students as ref_2
            on (ref_2.student_id2 *
-- 439493451
 ref_2.student_id)
          right join students as ref_3
            inner join students3 as ref_4
            on (ref_4.student_id4 is not NULL)
          on ((1<>1))
        on (ref_3.student_id2 *
-- 439493451
 ref_2.student_id2)
      inner join (select  
            (select student_id4 from students3)
               as c0, 
            ref_6.student_id as c1, 
            ref_5.student_id4 as c2, 
            ref_5.xxxxxxxx as c3, 
            ref_5.ttt as c4, 
            ref_5.xxxxxxxx as c5
          from 
            students3 as ref_5
              right join students as ref_6
              on (ref_5.student_id4 = ref_6.student_id )
          where (ref_5.xxxxxxxx &&
-- 791698927
 ref_5.ttt) 
            or (ref_5.ttt MOD
-- 847228023
 ref_5.student_id4)) as subq_0
      on (ref_3.student_id2 is NULL)
    inner join students3 as ref_7
              inner join students3 as ref_8
              on (ref_8.xxxxxxxx <>
-- 298625210
 ref_7.xxxxxxxx)
            inner join students3 as ref_9
            on (ref_7.student_id4 >
-- 246247255
 (select xxxxxxxx from students3)
                  )
          left join students as ref_10
          on (ref_8.student_id4 = ref_10.student_id )
        left join students as ref_11
          left join students as ref_12
          on (ref_11.student_id3 = ref_12.student_id )
        on (ref_7.xxxxxxxx |
-- 1319041805
 (select student_id4 from students3)
              )
      inner join (select  
              ref_14.xxxxxxxx as c0, 
              ref_14.student_id4 as c1, 
              ref_13.student_id4 as c2
            from 
              students3 as ref_13
                inner join students3 as ref_14
                on ((select student_id from students)
                       AND
-- 1545032460
 ref_14.ttt)
            where EXISTS (
              select  
                  ref_15.xxxxxxxx as c0, 
                  ref_14.ttt as c1, 
                  ref_13.xxxxxxxx as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_14.student_id4 as c4, 
                  ref_13.student_id4 as c5, 
                  ref_15.ttt as c6, 
                  ref_13.ttt as c7, 
                  ref_15.ttt as c8, 
                  ref_15.student_id4 as c9, 
                  ref_15.student_id4 as c10, 
                  ref_14.student_id4 as c11, 
                  ref_14.xxxxxxxx as c12, 
                  ref_14.student_id4 as c13, 
                  ref_13.xxxxxxxx as c14, 
                  14 as c15, 
                  ref_14.xxxxxxxx as c16, 
                  ref_14.student_id4 as c17
                from 
                  students3 as ref_15
                where ref_15.ttt &
-- 84353895
 ref_13.ttt)) as subq_1
        right join (select  
              ref_16.student_id as c0, 
              ref_16.student_id3 as c1, 
              ref_16.student_id3 as c2, 
              ref_16.student_id2 as c3
            from 
              students as ref_16
            where ref_16.student_id LIKE
-- 328298285
 (select ttt from students3)
                ) as subq_2
        on ((subq_1.c1 is NULL) 
            or (subq_1.c0 >=
-- 212251746
 (select ttt from students3)
                ))
      on ((((((1<>1)) 
                and (ref_9.xxxxxxxx ||
-- 524305153
 ref_9.xxxxxxxx)) 
              and ((1<>1))) 
            and ((select student_id4 from students3)
                 is not NULL)) 
          and ((1=1)))
    on (VALUES
-- 420544861
(
          subq_0.c5) <=
-- 705178736
 ref_7.xxxxxxxx)
where ref_0.xxxxxxxx &
-- 943947739
 ref_8.ttt