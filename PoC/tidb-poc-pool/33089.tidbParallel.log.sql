select  
  subq_2.c3 as c0, 
  ref_7.student_id2 as c1
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1, 
          ref_1.student_id4 as c2, 
          (select student_id2 from students)
             as c3
        from 
          students3 as ref_0
            inner join students3 as ref_1
            on ((1<>1))
        where ref_1.student_id4 AND
-- 500212242
 ref_0.student_id4) as subq_0
    inner join (select  
              (select student_id3 from students)
                 as c0, 
              ref_3.student_id4 as c1, 
              23 as c2, 
              ref_2.student_id3 as c3, 
              ref_3.student_id4 as c4, 
              ref_3.xxxxxxxx as c5, 
              ref_2.student_id2 as c6, 
              ref_2.student_id2 as c7, 
              ref_2.student_id3 as c8, 
              ref_2.student_id as c9, 
              ref_2.student_id as c10, 
              ref_3.xxxxxxxx as c11, 
              ref_3.xxxxxxxx as c12, 
              ref_2.student_id2 as c13, 
              ref_2.student_id as c14, 
              ref_2.student_id2 as c15
            from 
              students as ref_2
                right join students3 as ref_3
                on (EXISTS (
                    select  
                        ref_3.student_id4 as c0
                      from 
                        students as ref_4
                      where (1=1)))
            where ref_3.ttt |
-- 819584238
 ref_3.xxxxxxxx) as subq_1
        right join (select  
                ref_5.student_id3 as c0, 
                ref_5.student_id2 as c1, 
                (select xxxxxxxx from students3)
                   as c2, 
                ref_5.student_id as c3, 
                ref_5.student_id as c4
              from 
                students as ref_5
              where (ref_5.student_id3 is not NULL) 
                and (null !=
-- 1042137798
 (select xxxxxxxx from students3)
                    )) as subq_2
          left join students3 as ref_6
              inner join students as ref_7
              on (ref_7.student_id3 <
-- 677013029
 ref_7.student_id)
            inner join students3 as ref_8
              left join students3 as ref_9
              on (ref_8.student_id4 !=
-- 1453801203
 ref_8.student_id4)
            on (ref_7.student_id = ref_9.student_id4 )
          on (subq_2.c3 = ref_7.student_id )
        on ((subq_1.c9 =
-- 1479214144
 ref_9.ttt) 
            and (subq_1.c12 OR
-- 496452140
 subq_1.c4))
      left join (select  
            ref_10.student_id3 as c0, 
            ref_10.student_id as c1, 
            ref_10.student_id3 as c2, 
            ref_10.student_id2 as c3
          from 
            students as ref_10
          where (select student_id from students)
               MOD
-- 394865224
 null) as subq_3
      on (subq_2.c1 = subq_3.c0 )
    on (VALUES
-- 503644409
(
          subq_0.c0) =
-- 1640698607
 case when null &
-- 695630512
 subq_1.c9 then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
          )
where subq_3.c0 >=
-- 1361039674
 ref_8.ttt