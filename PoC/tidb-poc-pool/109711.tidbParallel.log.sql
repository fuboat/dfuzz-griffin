select  
  ref_0.student_id2 as c0, 
  subq_0.c0 as c1, 
  ref_0.student_id as c2, 
  case when coalesce(subq_0.c0,
        SUBTIME
-- 1443491243
(
          ref_0.student_id,
          ref_0.student_id3)) %
-- 1059961393
 ref_1.ttt then subq_1.c0 else subq_1.c0 end
     as c3, 
  ref_1.student_id4 as c4, 
  subq_2.c0 as c5
from 
  students as ref_0
        inner join students3 as ref_1
        on (ref_1.xxxxxxxx ||
-- 114760235
 ref_1.ttt)
      inner join (select  
              ref_2.ttt as c0
            from 
              students3 as ref_2
                inner join students3 as ref_3
                on (ref_3.ttt <
-- 601385644
 ref_3.xxxxxxxx)
            where (null OR
-- 318561886
 ref_2.student_id4) 
              or (((select xxxxxxxx from students3)
                     AND
-- 559301039
 ref_3.ttt) 
                or (((select xxxxxxxx from students3)
                       ^
-- 962033002
 ref_3.ttt) 
                  and (((ref_3.ttt ^
-- 235745791
 ref_3.student_id4) 
                      and (ref_2.student_id4 *
-- 2147469841
 ref_3.xxxxxxxx)) 
                    and (ref_3.xxxxxxxx LIKE
-- 1081174232
 ref_2.xxxxxxxx))))) as subq_0
        right join (select  
              ref_4.student_id as c0
            from 
              students as ref_4
            where (((select student_id4 from students3)
                     is not NULL) 
                and ((1=1))) 
              or (null LIKE
-- 733053144
 (select ttt from students3)
                  )) as subq_1
        on (EXISTS (
            select  
                subq_1.c0 as c0, 
                ref_5.student_id4 as c1, 
                subq_1.c0 as c2, 
                subq_1.c0 as c3, 
                subq_0.c0 as c4, 
                subq_0.c0 as c5, 
                94 as c6
              from 
                students3 as ref_5
              where null <
-- 601385644
 ref_5.xxxxxxxx))
      on (ref_0.student_id2 AND
-- 816504794
 ref_1.xxxxxxxx)
    right join (select  
          ref_7.student_id2 as c0
        from 
          students3 as ref_6
            right join students as ref_7
                inner join students3 as ref_8
                on (ref_8.xxxxxxxx is NULL)
              right join students3 as ref_9
              on (ref_8.student_id4 MOD
-- 696947386
 ref_8.xxxxxxxx)
            on (ref_6.student_id4 &&
-- 221558440
 ref_8.ttt)
        where EXISTS (
          select  
              ref_7.student_id3 as c0, 
              ref_9.xxxxxxxx as c1, 
              ref_9.ttt as c2, 
              ref_11.student_id4 as c3, 
              ref_9.ttt as c4
            from 
              students3 as ref_10
                inner join students3 as ref_11
                on (ref_10.ttt is NULL)
            where ref_9.xxxxxxxx AND
-- 559301039
 ref_9.ttt)) as subq_2
    on (subq_0.c0 is not NULL)
where (((1<>1)) 
    and (subq_1.c0 |
-- 1392740049
 VALUES
-- 395738724
(
        ref_0.student_id))) 
  or (case when (select ttt from students3)
           <>
-- 1850952926
 ref_1.xxxxxxxx then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
       XOR
-- 864101839
 ref_0.student_id2)