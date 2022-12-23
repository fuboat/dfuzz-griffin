select  
  case when (subq_0.c3 XOR
-- 2114864682
 subq_0.c3) 
      or ((subq_0.c3 is not NULL) 
        and ((1<>1))) then subq_0.c4 else subq_0.c4 end
     as c0, 
  subq_0.c3 as c1, 
  coalesce(subq_0.c2,
    subq_0.c4) as c2, 
  subq_0.c3 as c3, 
  (select student_id2 from students)
     as c4, 
  subq_0.c2 as c5, 
  subq_0.c3 as c6
from 
  (select  
        ref_0.ttt as c0, 
        ref_2.ttt as c1, 
        case when ref_1.student_id4 ||
-- 424440987
 ref_2.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           as c2, 
        ref_3.student_id3 as c3, 
        ref_2.xxxxxxxx as c4
      from 
        students3 as ref_0
            right join students3 as ref_1
            on ((1=1))
          inner join students3 as ref_2
            inner join students as ref_3
            on (ref_3.student_id2 ||
-- 424440987
 ref_2.xxxxxxxx)
          on (ref_1.ttt AND
-- 877271861
 85)
      where (select ttt from students3)
           ||
-- 1828269806
 ANY_VALUE
-- 326224223
(
          ref_1.ttt)) as subq_0
where EXISTS (
  select  
      subq_1.c0 as c0, 
      JSON_MERGE
-- 2136993993
(
        subq_0.c3,
        subq_1.c1) as c1, 
      subq_1.c0 as c2, 
      subq_1.c1 as c3, 
      subq_0.c1 as c4, 
      subq_0.c0 as c5, 
      subq_0.c2 as c6
    from 
      (select  
            ref_5.student_id3 as c0, 
            subq_0.c4 as c1
          from 
            students3 as ref_4
              left join students as ref_5
                inner join students3 as ref_6
                on (ref_6.ttt ^
-- 2057713583
 ref_6.xxxxxxxx)
              on (ref_6.ttt ^
-- 2057713583
 ref_6.xxxxxxxx)
          where ((EXISTS (
                select  
                    ref_4.student_id4 as c0, 
                    ref_6.ttt as c1, 
                    ref_7.ttt as c2
                  from 
                    students3 as ref_7
                  where (subq_0.c2 <
-- 1137623530
 64) 
                    or (subq_0.c4 ||
-- 1105073795
 subq_0.c4))) 
              or ((ref_4.xxxxxxxx ^
-- 100890925
 subq_0.c1) 
                or (ref_4.xxxxxxxx =
-- 1546612949
 ref_4.xxxxxxxx))) 
            or ((ref_4.ttt MOD
-- 1545658208
 subq_0.c4) 
              and (EXISTS (
                select  
                    subq_0.c0 as c0, 
                    ref_6.ttt as c1, 
                    (select ttt from students3)
                       as c2, 
                    ref_5.student_id2 as c3, 
                    ref_6.student_id4 as c4, 
                    ref_4.ttt as c5, 
                    ref_6.student_id4 as c6, 
                    ref_4.student_id4 as c7, 
                    (select student_id from students)
                       as c8, 
                    ref_8.student_id3 as c9, 
                    91 as c10
                  from 
                    students as ref_8
                  where EXISTS (
                    select  
                        ref_5.student_id2 as c0, 
                        ref_4.ttt as c1, 
                        (select student_id from students)
                           as c2, 
                        ref_9.student_id3 as c3, 
                        ref_5.student_id3 as c4, 
                        ref_9.student_id2 as c5, 
                        ref_9.student_id3 as c6, 
                        subq_0.c1 as c7, 
                        22 as c8, 
                        ref_9.student_id as c9, 
                        ref_6.xxxxxxxx as c10, 
                        ref_5.student_id as c11, 
                        ref_6.ttt as c12, 
                        ref_8.student_id3 as c13, 
                        ref_4.ttt as c14, 
                        ref_9.student_id as c15, 
                        27 as c16, 
                        subq_0.c0 as c17, 
                        ref_8.student_id as c18, 
                        subq_0.c2 as c19, 
                        subq_0.c1 as c20, 
                        ref_5.student_id as c21, 
                        ref_8.student_id2 as c22, 
                        ref_8.student_id3 as c23, 
                        ref_4.student_id4 as c24, 
                        ref_6.xxxxxxxx as c25, 
                        ref_8.student_id as c26, 
                        ref_4.ttt as c27
                      from 
                        students as ref_9
                      where subq_0.c2 is NULL))))) as subq_1
    where subq_1.c0 %
-- 931615092
 VALUES
-- 1778174669
(
        subq_1.c1))