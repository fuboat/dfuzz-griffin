select  
  subq_1.c13 as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c1 as c1, 
        subq_0.c2 as c2, 
        subq_0.c1 as c3, 
        subq_0.c1 as c4, 
        FLOOR
-- 1245855809
(
          (select student_id4 from students3)
            ) as c5, 
        subq_0.c1 as c6, 
        nullif(subq_0.c0,
          subq_0.c2) as c7, 
        case when EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_3.student_id2 as c1
              from 
                students as ref_3
              where EXISTS (
                select  
                    (select student_id2 from students)
                       as c0, 
                    ref_4.student_id4 as c1, 
                    ref_4.ttt as c2, 
                    subq_0.c1 as c3, 
                    ref_3.student_id2 as c4, 
                    ref_3.student_id as c5, 
                    ref_3.student_id2 as c6, 
                    subq_0.c1 as c7, 
                    ref_4.student_id4 as c8, 
                    (select ttt from students3)
                       as c9
                  from 
                    students3 as ref_4
                  where (1<>1))) then (select student_id from students)
             else (select student_id from students)
             end
           as c8, 
        subq_0.c1 as c9, 
        subq_0.c1 as c10, 
        subq_0.c0 as c11, 
        subq_0.c1 as c12, 
        (select student_id4 from students3)
           as c13
      from 
        (select  
              8 as c0, 
              (select student_id from students)
                 as c1, 
              ref_1.student_id2 as c2
            from 
              students as ref_0
                  left join students as ref_1
                  on (ref_0.student_id = ref_1.student_id )
                left join students as ref_2
                on (ref_1.student_id2 = ref_2.student_id )
            where (select ttt from students3)
                 =
-- 747476310
 (select ttt from students3)
                ) as subq_0
      where case when subq_0.c1 *
-- 396738139
 subq_0.c2 then case when (((1<>1)) 
                and (subq_0.c0 *
-- 59810700
 null)) 
              and (((select xxxxxxxx from students3)
                     XOR
-- 282903103
 subq_0.c1) 
                and (EXISTS (
                  select  
                      subq_0.c0 as c0, 
                      17 as c1, 
                      subq_0.c1 as c2, 
                      subq_0.c2 as c3, 
                      subq_0.c1 as c4, 
                      subq_0.c1 as c5, 
                      subq_0.c2 as c6, 
                      subq_0.c2 as c7, 
                      (select ttt from students3)
                         as c8
                    from 
                      students as ref_5
                    where ref_5.student_id is not NULL))) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (((1<>1)) 
                and (subq_0.c0 *
-- 59810700
 null)) 
              and (((select xxxxxxxx from students3)
                     XOR
-- 282903103
 subq_0.c1) 
                and (EXISTS (
                  select  
                      subq_0.c0 as c0, 
                      17 as c1, 
                      subq_0.c1 as c2, 
                      subq_0.c2 as c3, 
                      subq_0.c1 as c4, 
                      subq_0.c1 as c5, 
                      subq_0.c2 as c6, 
                      subq_0.c2 as c7, 
                      (select ttt from students3)
                         as c8
                    from 
                      students as ref_5
                    where ref_5.student_id is not NULL))) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           !=
-- 1293315824
 (select xxxxxxxx from students3)
          ) as subq_1
where subq_1.c1 is NULL