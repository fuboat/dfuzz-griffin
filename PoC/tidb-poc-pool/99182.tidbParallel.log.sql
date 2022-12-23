select  
  ref_6.ttt as c0
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id3 as c6, 
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0
                from 
                  students3 as ref_1
                where ref_1.ttt =
-- 625032172
 ref_1.ttt) then ref_0.student_id3 else ref_0.student_id3 end
             as c7
        from 
          students as ref_0
        where (select ttt from students3)
             ||
-- 345367818
 (select ttt from students3)
            ) as subq_0
    right join students as ref_2
      left join students3 as ref_3
            inner join students as ref_4
              right join students3 as ref_5
              on (ref_5.ttt <=
-- 1335354340
 ref_4.student_id2)
            on (80 OR
-- 318561886
 ref_5.xxxxxxxx)
          right join students3 as ref_6
            left join students as ref_7
            on (EXISTS (
                select  
                    ref_7.student_id2 as c0
                  from 
                    students as ref_8
                  where ((1<>1)) 
                    or (EXISTS (
                      select  
                          ref_6.xxxxxxxx as c0, 
                          29 as c1, 
                          ref_8.student_id3 as c2, 
                          ref_7.student_id as c3, 
                          (select student_id2 from students)
                             as c4, 
                          ref_6.xxxxxxxx as c5, 
                          ref_9.student_id2 as c6, 
                          ref_8.student_id3 as c7, 
                          ref_6.ttt as c8, 
                          ref_7.student_id as c9
                        from 
                          students as ref_9
                        where (select student_id from students)
                             is not NULL))))
          on (74 is not NULL)
        inner join (select  
              ref_10.xxxxxxxx as c0, 
              ref_10.xxxxxxxx as c1, 
              ref_10.ttt as c2, 
              ref_10.ttt as c3, 
              ref_10.ttt as c4, 
              ref_10.xxxxxxxx as c5, 
              ref_10.student_id4 as c6, 
              ref_10.student_id4 as c7, 
              ref_10.student_id4 as c8, 
              ref_10.xxxxxxxx as c9, 
              ref_10.ttt as c10, 
              ref_10.ttt as c11, 
              ref_10.student_id4 as c12, 
              ref_10.xxxxxxxx as c13, 
              ref_10.xxxxxxxx as c14, 
              (select student_id3 from students)
                 as c15, 
              ref_10.ttt as c16, 
              96 as c17, 
              ref_10.xxxxxxxx as c18, 
              ref_10.ttt as c19, 
              ref_10.student_id4 as c20
            from 
              students3 as ref_10
            where 66 |
-- 1605539862
 ref_10.student_id4) as subq_1
        on (ref_7.student_id2 = subq_1.c6 )
      on (ref_2.student_id is not NULL)
    on (subq_1.c7 =
-- 1070575321
 subq_1.c3)
where ((subq_1.c9 MOD
-- 1184214677
 subq_1.c4) 
    or (subq_1.c16 ||
-- 345367818
 subq_1.c3)) 
  and ((ref_4.student_id2 is NULL) 
    or (JSON_MERGE
-- 1397489210
(
        VALUES
-- 1517358825
(
          subq_1.c4),
        ref_7.student_id2) &
-- 1956297539
 subq_1.c0))