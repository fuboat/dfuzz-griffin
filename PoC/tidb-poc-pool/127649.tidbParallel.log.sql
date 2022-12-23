select  
  SUBTIME
-- 234815955
(
    subq_1.c7,
    CHAR
-- 1367209095
(
      subq_0.c2,
      subq_2.c11)) as c0
from 
  (select  
              ref_2.student_id3 as c0, 
              ref_1.ttt as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_2.student_id2 as c3
            from 
              students3 as ref_0
                  left join students3 as ref_1
                  on ((ref_0.ttt is NULL) 
                      or (null LIKE
-- 1455590964
 null))
                left join students as ref_2
                on ((1<>1))
            where ((1=1)) 
              and (ref_0.xxxxxxxx is NULL)) as subq_0
        left join students3 as ref_3
        on (ref_3.ttt *
-- 378409503
 subq_0.c1)
      left join (select  
            76 as c0, 
            ref_4.ttt as c1, 
            ref_4.ttt as c2, 
            ref_5.student_id4 as c3, 
            ref_5.student_id4 as c4, 
            ref_4.student_id4 as c5, 
            ref_5.student_id4 as c6, 
            ref_5.xxxxxxxx as c7
          from 
            students3 as ref_4
              inner join students3 as ref_5
              on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
          where (ref_4.xxxxxxxx >=
-- 364319529
 ref_4.ttt) 
            or ((ref_4.student_id4 MOD
-- 1276673168
 (select student_id4 from students3)
                  ) 
              and ((ref_5.student_id4 is NULL) 
                and (null XOR
-- 864101839
 ref_4.student_id4)))) as subq_1
      on (subq_0.c3 <=
-- 776532036
 subq_1.c7)
    right join (select  
          ref_6.ttt as c0, 
          ref_6.ttt as c1, 
          ref_7.student_id3 as c2, 
          ref_6.student_id4 as c3, 
          ref_6.xxxxxxxx as c4, 
          ref_7.student_id2 as c5, 
          ref_7.student_id2 as c6, 
          ref_7.student_id3 as c7, 
          ref_6.xxxxxxxx as c8, 
          ref_7.student_id as c9, 
          ref_7.student_id3 as c10, 
          ref_6.xxxxxxxx as c11, 
          case when ref_6.ttt <
-- 706043324
 ref_6.ttt then ref_7.student_id else ref_7.student_id end
             as c12, 
          ref_6.ttt as c13
        from 
          students3 as ref_6
            inner join students as ref_7
            on (EXISTS (
                select  
                    ref_8.student_id3 as c0, 
                    (select student_id2 from students)
                       as c1, 
                    ref_8.student_id as c2, 
                    ref_6.xxxxxxxx as c3, 
                    ref_8.student_id as c4, 
                    ref_8.student_id2 as c5
                  from 
                    students as ref_8
                  where (1<>1)))
        where EXISTS (
          select  
              ref_9.student_id2 as c0, 
              ref_7.student_id3 as c1
            from 
              students as ref_9
            where (select student_id2 from students)
                 is not NULL)) as subq_2
    on (((1<>1)) 
        or ((1=1)))
where subq_0.c1 &
-- 610515434
 VALUES
-- 6555366
(
    subq_2.c0)