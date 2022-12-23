select  
  nullif(subq_0.c3,
    subq_0.c0) as c0
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id3 as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id3 as c4
          from 
            students as ref_0
              right join students as ref_1
              on (null &&
-- 957893884
 ref_0.student_id)
          where (ref_0.student_id3 OR
-- 1287483036
 (select ttt from students3)
                ) 
            and (((((ref_0.student_id2 is not NULL) 
                    or (((ref_0.student_id2 XOR
-- 1004012459
 ref_1.student_id2) 
                        and ((select ttt from students3)
                             &&
-- 1653005979
 ref_0.student_id2)) 
                      and ((select xxxxxxxx from students3)
                           <
-- 815611343
 (select ttt from students3)
                          ))) 
                  or (null >
-- 560130791
 (select ttt from students3)
                      )) 
                or (null OR
-- 1336573917
 (select ttt from students3)
                    )) 
              and ((1<>1)))) as subq_0
      left join (select  
            ref_3.student_id as c0, 
            ref_4.ttt as c1, 
            ref_4.xxxxxxxx as c2, 
            ref_4.student_id4 as c3, 
            ref_2.student_id as c4, 
            ref_4.xxxxxxxx as c5, 
            ref_3.student_id3 as c6, 
            ref_4.ttt as c7, 
            ref_4.xxxxxxxx as c8, 
            ref_2.student_id as c9, 
            ref_3.student_id2 as c10, 
            ref_4.ttt as c11, 
            76 as c12, 
            ref_3.student_id3 as c13, 
            ref_4.student_id4 as c14, 
            ref_4.ttt as c15, 
            ref_3.student_id as c16, 
            ref_2.student_id as c17, 
            ref_4.student_id4 as c18, 
            ref_2.student_id2 as c19, 
            ref_3.student_id2 as c20, 
            ref_3.student_id as c21
          from 
            students as ref_2
              left join students as ref_3
                inner join students3 as ref_4
                on (EXISTS (
                    select  
                        (select student_id4 from students3)
                           as c0
                      from 
                        students3 as ref_5
                      where ((1<>1)) 
                        or (ref_5.xxxxxxxx >=
-- 1702750723
 ref_5.student_id4)))
              on (ref_2.student_id2 = ref_3.student_id )
          where ref_4.xxxxxxxx MOD
-- 1772054180
 ref_4.ttt) as subq_1
      on (subq_1.c9 is NULL)
    right join (select  
            ref_7.student_id4 as c0, 
            ref_6.student_id2 as c1, 
            (select ttt from students3)
               as c2, 
            (select student_id2 from students)
               as c3, 
            ref_7.ttt as c4, 
            ref_7.ttt as c5, 
            ref_7.xxxxxxxx as c6, 
            ref_6.student_id as c7, 
            (select ttt from students3)
               as c8, 
            ref_7.xxxxxxxx as c9, 
            ref_6.student_id as c10, 
            ref_6.student_id as c11, 
            ref_7.ttt as c12, 
            ref_6.student_id3 as c13
          from 
            students as ref_6
              inner join students3 as ref_7
              on (null AND
-- 1119129706
 (select student_id from students)
                    )
          where ref_7.ttt is not NULL) as subq_2
      inner join (select  
            ref_8.student_id as c0, 
            ref_8.student_id3 as c1, 
            ref_8.student_id2 as c2, 
            ref_8.student_id3 as c3, 
            (select student_id3 from students)
               as c4, 
            ref_8.student_id3 as c5, 
            ref_8.student_id3 as c6, 
            ref_8.student_id2 as c7, 
            ref_8.student_id3 as c8
          from 
            students as ref_8
          where (select ttt from students3)
               |
-- 1799906078
 (select xxxxxxxx from students3)
              ) as subq_3
      on (subq_2.c6 &
-- 673424768
 subq_2.c2)
    on (subq_1.c5 |
-- 574027320
 acos
-- 145095475
(
          subq_2.c10))
where VALUES
-- 1882417411
(
    subq_1.c2) <
-- 545320585
 subq_1.c8