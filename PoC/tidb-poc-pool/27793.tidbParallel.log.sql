select  
  subq_0.c2 as c0, 
  subq_0.c1 as c1, 
  subq_0.c4 as c2
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_1.student_id as c1, 
        ref_1.student_id as c2, 
        CONCAT_WS
-- 805980199
(
          ref_0.student_id4,
          ref_0.ttt) as c3, 
        ref_1.student_id2 as c4
      from 
        students3 as ref_0
          right join students as ref_1
            inner join students3 as ref_2
              right join students3 as ref_3
              on ((ref_3.student_id4 ||
-- 1056677006
 ref_3.ttt) 
                  and (ref_3.ttt XOR
-- 1221117890
 ref_3.xxxxxxxx))
            on ((select ttt from students3)
                   =
-- 647336451
 ref_1.student_id2)
          on ((1=1))
      where ref_2.xxxxxxxx is NULL) as subq_0
where ((subq_0.c0 ||
-- 1765524865
 case when (subq_0.c0 is NULL) 
          or ((((((((1<>1)) 
                      or ((((select student_id from students)
                               is not NULL) 
                          or (((subq_0.c0 %
-- 1815368623
 subq_0.c3) 
                              and ((((1=1)) 
                                  and (subq_0.c1 is not NULL)) 
                                and ((1<>1)))) 
                            or ((select ttt from students3)
                                 &&
-- 734899758
 (select ttt from students3)
                                ))) 
                        and (null /
-- 2120757938
 (select ttt from students3)
                            ))) 
                    or (((subq_0.c0 XOR
-- 765928468
 null) 
                        or (null ||
-- 408461159
 subq_0.c1)) 
                      and ((1=1)))) 
                  or (subq_0.c3 ||
-- 1765524865
 null)) 
                and ((select ttt from students3)
                     <=
-- 1016835481
 subq_0.c1)) 
              or (null !=
-- 1743983644
 (select ttt from students3)
                  )) 
            and ((subq_0.c4 is NULL) 
              and (((select ttt from students3)
                     <>
-- 2022102749
 subq_0.c0) 
                or (subq_0.c2 AND
-- 1178328378
 subq_0.c1)))) then VALUES
-- 1686634414
(
          subq_0.c0) else VALUES
-- 1686634414
(
          subq_0.c0) end
        ) 
    or (subq_0.c4 |
-- 1544378032
 subq_0.c0)) 
  and (nullif(case when subq_0.c2 is NULL then subq_0.c3 else subq_0.c3 end
        ,
      subq_0.c3) %
-- 317497243
 subq_0.c2)