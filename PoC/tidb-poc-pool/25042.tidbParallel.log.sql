select  
  coalesce(case when (ref_7.ttt >=
-- 110613202
 ref_8.ttt) 
        or (((1<>1)) 
          or (EXISTS (
            select  
                ref_5.student_id2 as c0, 
                ref_0.student_id3 as c1, 
                ref_3.student_id2 as c2, 
                ref_7.ttt as c3, 
                ref_0.student_id2 as c4, 
                ref_12.ttt as c5, 
                ref_6.ttt as c6, 
                subq_0.c1 as c7, 
                ref_8.xxxxxxxx as c8, 
                subq_1.c9 as c9, 
                subq_0.c3 as c10, 
                56 as c11, 
                subq_1.c4 as c12, 
                ref_7.xxxxxxxx as c13, 
                ref_8.xxxxxxxx as c14, 
                subq_0.c1 as c15, 
                ref_5.student_id3 as c16, 
                subq_1.c9 as c17, 
                (select xxxxxxxx from students3)
                   as c18, 
                ref_8.ttt as c19, 
                55 as c20
              from 
                students3 as ref_12
              where ref_6.ttt !=
-- 596516649
 ref_8.xxxxxxxx))) then ref_7.student_id4 else ref_7.student_id4 end
      ,
    subq_0.c1) as c0, 
  ref_2.student_id as c1, 
  coalesce(subq_1.c8,
    subq_0.c4) as c2
from 
  students as ref_0
        inner join (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id3 as c2, 
                ref_1.student_id3 as c3, 
                ref_1.student_id3 as c4, 
                ref_1.student_id2 as c5
              from 
                students as ref_1
              where null <>
-- 1295166342
 null) as subq_0
          inner join students as ref_2
              right join students as ref_3
              on (((((select xxxxxxxx from students3)
                           !=
-- 2145174067
 45) 
                      or ((1<>1))) 
                    and ((select xxxxxxxx from students3)
                         XOR
-- 712633417
 ref_2.student_id)) 
                  or (ref_3.student_id2 LIKE
-- 1503885238
 ref_3.student_id2))
            right join students as ref_4
            on (((((((((null =
-- 711645630
 null) 
                              and ((select ttt from students3)
                                   &&
-- 927612902
 (select ttt from students3)
                                  )) 
                            or (((1=1)) 
                              and (ref_4.student_id ^
-- 126401947
 null))) 
                          and ((1<>1))) 
                        and (ref_2.student_id is NULL)) 
                      or (ref_3.student_id2 is NULL)) 
                    or (ref_4.student_id3 is not NULL)) 
                  and ((((1<>1)) 
                      and (null !=
-- 1315634022
 null)) 
                    and (null *
-- 1911165193
 (select ttt from students3)
                        ))) 
                or ((1<>1)))
          on ((null >
-- 1857962504
 subq_0.c5) 
              and ((1<>1)))
        on ((ref_3.student_id3 is NULL) 
            or ((select ttt from students3)
                 >=
-- 110613202
 null))
      inner join students as ref_5
      on (ref_2.student_id LIKE
-- 136495343
 null)
    inner join students3 as ref_6
        left join students3 as ref_7
          right join students3 as ref_8
          on (ref_8.xxxxxxxx <>
-- 995706887
 ref_7.ttt)
        on (92 is NULL)
      left join (select  
            ref_9.student_id3 as c0, 
            ref_9.student_id2 as c1, 
            ref_9.student_id2 as c2, 
            ref_9.student_id2 as c3, 
            ref_9.student_id3 as c4, 
            ref_9.student_id2 as c5, 
            ref_9.student_id3 as c6, 
            ref_9.student_id2 as c7, 
            ref_9.student_id as c8, 
            ref_9.student_id as c9
          from 
            students as ref_9
          where EXISTS (
            select  
                ref_9.student_id as c0, 
                ref_10.xxxxxxxx as c1, 
                (select student_id from students)
                   as c2, 
                25 as c3, 
                41 as c4
              from 
                students3 as ref_10
                  right join students3 as ref_11
                  on ((1<>1))
              where ref_10.ttt &
-- 760313750
 ref_10.xxxxxxxx)) as subq_1
      on (VALUES
-- 1612071710
(
            ref_8.ttt) *
-- 112805732
 ref_6.ttt)
    on ((1=1))
where subq_0.c1 <
-- 2027907669
 subq_1.c9