select  
  case when ref_2.student_id is not NULL then ref_13.student_id else ref_13.student_id end
     as c0
from 
  students3 as ref_0
            right join students as ref_1
              inner join students as ref_2
              on (null >
-- 608794798
 70)
            on (ref_0.student_id4 = ref_2.student_id )
          left join students as ref_3
          on (ref_0.ttt <>
-- 1015473649
 ref_0.ttt)
        inner join (select  
                ref_4.student_id2 as c0
              from 
                students as ref_4
              where (null >
-- 6826220
 null) 
                or ((1<>1))) as subq_0
          inner join students3 as ref_5
                left join students3 as ref_6
                on (ref_6.student_id4 <
-- 1260559764
 ref_5.ttt)
              left join students as ref_7
              on (ref_6.student_id4 = ref_7.student_id )
            right join students3 as ref_8
            on (ref_6.ttt <>
-- 2119547937
 ref_8.xxxxxxxx)
          on ((ref_6.xxxxxxxx OR
-- 610090555
 ref_5.xxxxxxxx) 
              and ((1=1)))
        on (ref_5.xxxxxxxx =
-- 249814746
 (select xxxxxxxx from students3)
              )
      inner join (select  
              ref_9.student_id as c0, 
              ref_9.student_id2 as c1, 
              ref_9.student_id as c2, 
              ref_9.student_id3 as c3
            from 
              students as ref_9
            where (1<>1)) as subq_1
        right join students as ref_10
        on (subq_1.c3 is NULL)
      on (((ref_0.xxxxxxxx LIKE
-- 1402779368
 ref_0.student_id4) 
            or ((ref_0.ttt /
-- 269227448
 ref_8.xxxxxxxx) 
              or (ref_5.xxxxxxxx >=
-- 407545848
 subq_1.c3))) 
          and (ref_6.xxxxxxxx &&
-- 928046758
 ref_8.xxxxxxxx))
    inner join students3 as ref_11
        inner join students3 as ref_12
          left join students as ref_13
          on (ref_12.student_id4 = ref_13.student_id )
        on ((ref_12.xxxxxxxx <
-- 2127640526
 ref_12.xxxxxxxx) 
            and ((((1<>1)) 
                and (null >=
-- 486083200
 ref_13.student_id2)) 
              and (EXISTS (
                select  
                    ref_12.ttt as c0, 
                    ref_14.ttt as c1, 
                    75 as c2, 
                    ref_11.xxxxxxxx as c3, 
                    ref_12.ttt as c4, 
                    ref_13.student_id2 as c5, 
                    (select ttt from students3)
                       as c6, 
                    ref_14.xxxxxxxx as c7, 
                    ref_13.student_id2 as c8
                  from 
                    students3 as ref_14
                  where ((select student_id4 from students3)
                         AND
-- 389569690
 (select xxxxxxxx from students3)
                        ) 
                    or ((1<>1))))))
      inner join (select  
            (select xxxxxxxx from students3)
               as c0, 
            ref_15.xxxxxxxx as c1, 
            ref_15.student_id4 as c2, 
            ref_15.ttt as c3, 
            ref_15.ttt as c4, 
            ref_15.xxxxxxxx as c5, 
            ref_15.xxxxxxxx as c6, 
            ref_15.ttt as c7, 
            ref_15.xxxxxxxx as c8
          from 
            students3 as ref_15
          where EXISTS (
            select  
                ref_16.ttt as c0, 
                ref_15.ttt as c1
              from 
                students3 as ref_16
              where ref_16.ttt is NULL)) as subq_2
      on ((select student_id from students)
             !=
-- 350573633
 subq_2.c2)
    on (ref_7.student_id3 =
-- 779978004
 subq_2.c0)
where VALUES
-- 559328084
(
    ref_8.ttt) <>
-- 1572125094
 ref_6.xxxxxxxx