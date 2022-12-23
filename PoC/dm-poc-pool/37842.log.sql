WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          case when ((ref_0.student_id <=
-- 271247730
 ref_0.student_id) 
                or (ref_0.student_id is not NULL)) 
              or (EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    ref_1.student_id as c1, 
                    ref_0.student_id as c2, 
                    ref_1.student_id2 as c3, 
                    ref_0.student_id as c4, 
                    ref_1.student_id2 as c5, 
                    ref_1.student_id as c6, 
                    ref_1.student_id as c7, 
                    ref_0.student_id2 as c8, 
                    ref_0.student_id2 as c9, 
                    ref_0.student_id2 as c10, 
                    ref_1.student_id2 as c11, 
                    ref_0.student_id2 as c12, 
                    ref_0.student_id as c13, 
                    2 as c14, 
                    ref_1.student_id as c15, 
                    ref_0.student_id2 as c16, 
                    ref_0.student_id2 as c17, 
                    ref_0.student_id as c18, 
                    ref_0.student_id as c19, 
                    ref_1.student_id2 as c20, 
                    ref_1.student_id as c21, 
                    ref_0.student_id as c22, 
                    ref_1.student_id2 as c23, 
                    ref_1.student_id2 as c24, 
                    ref_0.student_id2 as c25, 
                    ref_1.student_id2 as c26, 
                    ref_1.student_id2 as c27, 
                    ref_0.student_id2 as c28, 
                    ref_0.student_id as c29
                  from 
                    students as ref_1
                  where ref_1.student_id2 LIKE
-- 1415157478
 ref_1.student_id2)) then 8 else 8 end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where (ref_0.student_id2 is NULL) 
          or (ref_0.student_id ==
-- 1549708776
 ref_0.student_id)) as subq_0
  where cast(nullif((select student_id from students)
        ,
      (select student_id from students)
        ) as DOUBLE) !=
-- 1633066900
 case when subq_0.c1 is NULL then case when EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_4.student_id as c1, 
              subq_0.c0 as c2, 
              ref_2.student_id as c3, 
              ref_2.student_id2 as c4, 
              (select student_id from students)
                 as c5, 
              ref_3.student_id2 as c6
            from 
              students as ref_2
                  right join students as ref_3
                  on (((1<>1)) 
                      or ((cast(null as DOUBLE) >=
-- 2064440178
 ref_2.student_id) 
                        or ((1=1))))
                right join students as ref_4
                  inner join students as ref_5
                  on (ref_5.student_id =
-- 1100668891
 ref_5.student_id)
                on (ref_4.student_id is not NULL)
            where ref_2.student_id <=
-- 271247730
 ref_2.student_id) then case when cast(null as DOUBLE) !=
-- 1633066900
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           else case when cast(null as DOUBLE) !=
-- 1633066900
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           end
         else case when EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_4.student_id as c1, 
              subq_0.c0 as c2, 
              ref_2.student_id as c3, 
              ref_2.student_id2 as c4, 
              (select student_id from students)
                 as c5, 
              ref_3.student_id2 as c6
            from 
              students as ref_2
                  right join students as ref_3
                  on (((1<>1)) 
                      or ((cast(null as DOUBLE) >=
-- 2064440178
 ref_2.student_id) 
                        or ((1=1))))
                right join students as ref_4
                  inner join students as ref_5
                  on (ref_5.student_id =
-- 1100668891
 ref_5.student_id)
                on (ref_4.student_id is not NULL)
            where ref_2.student_id <=
-- 271247730
 ref_2.student_id) then case when cast(null as DOUBLE) !=
-- 1633066900
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           else case when cast(null as DOUBLE) !=
-- 1633066900
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           end
         end
      )
select  
    subq_2.c1 as c0, 
    79 as c1, 
    subq_2.c0 as c2, 
    LEFT
-- 1452474264
(
      cast(subq_1.c1 as TEXT),
      cast(case when subq_1.c1 LIKE
-- 37162164
 (select student_id from students)
             then cast(null as DOUBLE) else cast(null as DOUBLE) end
         as DOUBLE)) as c3, 
    subq_1.c0 as c4, 
    subq_2.c0 as c5, 
    (select student_id2 from students)
       as c6, 
    subq_2.c1 as c7
  from 
    (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id2 as c1
          from 
            students as ref_6
          where (ref_6.student_id2 LIKE
-- 37162164
 ref_6.student_id) 
            and ((1=1))) as subq_1
      inner join (select  
            ref_8.c2 as c0, 
            ref_8.c4 as c1
          from 
            students as ref_7
                inner join jennifer_0 as ref_8
                on (ref_7.student_id =
-- 1100668891
 ref_7.student_id)
              inner join students as ref_9
              on (ref_9.student_id >=
-- 2064440178
 ref_7.student_id)
          where cast(null as DOUBLE) !=
-- 1633066900
 ref_7.student_id) as subq_2
      on (cast(null as DOUBLE) <=
-- 271247730
 cast(null as DOUBLE))
  where cast(nullif(cast(null as DOUBLE),
      cast(null as DOUBLE)) as DOUBLE) <=
-- 271247730
 case when ((select student_id from students)
             LIKE
-- 1178641342
 subq_1.c0) 
        or (((1<>1)) 
          or (EXISTS (
            select  
                subq_2.c0 as c0, 
                subq_2.c0 as c1
              from 
                students as ref_10
              where ref_10.student_id !=
-- 1633066900
 ref_10.student_id))) then (select student_id from students)
         else (select student_id from students)
         end
      
