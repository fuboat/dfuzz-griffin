select  
  42 as c0, 
  subq_1.c1 as c1, 
  subq_1.c5 as c2, 
  subq_1.c6 as c3
from 
  (select  
        48 as c0, 
        ref_3.student_id2 as c1, 
        ref_2.student_id as c2, 
        subq_0.c2 as c3, 
        ref_2.student_id as c4, 
        subq_0.c4 as c5, 
        50 as c6, 
        ref_3.student_id3 as c7, 
        (select student_id from students)
           as c8
      from 
        (select  
                ref_0.student_id4 as c0, 
                ref_0.ttt as c1, 
                ref_1.ttt as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_1.ttt as c4, 
                63 as c5
              from 
                students3 as ref_0
                  inner join students3 as ref_1
                  on (ref_1.ttt >=
-- 224170893
 ref_1.xxxxxxxx)
              where ref_0.student_id4 !=
-- 373347640
 ref_0.ttt) as subq_0
          left join students as ref_2
            left join students as ref_3
            on (17 is not NULL)
          on ((subq_0.c3 OR
-- 433142383
 ref_2.student_id) 
              and (subq_0.c3 /
-- 2002144529
 subq_0.c0))
      where subq_0.c4 is not NULL) as subq_1
where nullif(VALUES
-- 1677930180
(
      subq_1.c5),
    nullif(PERIOD_DIFF
-- 1564190428
(
        case when subq_1.c0 XOR
-- 991156615
 subq_1.c1 then case when null =
-- 1503075218
 subq_1.c5 then null else null end
             else case when null =
-- 1503075218
 subq_1.c5 then null else null end
             end
          ,
        subq_1.c3),
      case when subq_1.c5 !=
-- 36372440
 subq_1.c3 then case when (subq_1.c3 >=
-- 224170893
 (select xxxxxxxx from students3)
                ) 
            or ((subq_1.c1 is not NULL) 
              or ((1<>1))) then null else null end
           else case when (subq_1.c3 >=
-- 224170893
 (select xxxxxxxx from students3)
                ) 
            or ((subq_1.c1 is not NULL) 
              or ((1<>1))) then null else null end
           end
        )) *
-- 1952822940
 case when subq_1.c2 MOD
-- 1368676368
 subq_1.c6 then null else null end
    