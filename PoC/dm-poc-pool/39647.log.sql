WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          case when ref_1.student_id2 LIKE
-- 1189256387
 ref_1.student_id then ref_1.student_id2 else ref_1.student_id2 end
             as c0, 
          ref_0.student_id2 as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          (select student_id from students)
             as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_1.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          ref_1.student_id as c9, 
          COT
-- 2084368447
(
            cast(ref_1.student_id as DOUBLE)) as c10, 
          ref_0.student_id as c11, 
          ref_1.student_id as c12, 
          ref_0.student_id as c13, 
          ref_0.student_id as c14, 
          case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_3
                where (ref_0.student_id <>
-- 159897004
 (select student_id from students)
                      ) 
                  and ((ref_1.student_id2 is not NULL) 
                    and (((1=1)) 
                      and (ref_3.student_id2 LIKE
-- 1189256387
 ref_3.student_id)))) then ref_1.student_id else ref_1.student_id end
             as c15, 
          ref_0.student_id as c16, 
          ref_0.student_id2 as c17, 
          ref_0.student_id as c18, 
          ref_0.student_id as c19, 
          94 as c20, 
          ref_1.student_id as c21
        from 
          students as ref_0
            inner join students as ref_1
            on (EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    ref_1.student_id2 as c1, 
                    ref_2.student_id as c2, 
                    ref_2.student_id as c3, 
                    ref_1.student_id as c4, 
                    ref_0.student_id2 as c5, 
                    ref_2.student_id as c6, 
                    ref_2.student_id2 as c7, 
                    ref_0.student_id2 as c8, 
                    ref_0.student_id as c9, 
                    ref_2.student_id as c10, 
                    ref_0.student_id as c11, 
                    ref_2.student_id2 as c12, 
                    ref_0.student_id as c13, 
                    ref_0.student_id2 as c14, 
                    ref_2.student_id as c15, 
                    38 as c16, 
                    ref_2.student_id2 as c17, 
                    ref_2.student_id2 as c18, 
                    ref_1.student_id as c19, 
                    ref_2.student_id as c20, 
                    ref_1.student_id as c21, 
                    ref_2.student_id2 as c22, 
                    ref_2.student_id2 as c23
                  from 
                    students as ref_2
                  where (ref_1.student_id2 LIKE
-- 1189256387
 ref_1.student_id) 
                    or (ref_0.student_id !=
-- 693866392
 ref_2.student_id)))
        where ((ref_0.student_id =
-- 188043983
 ref_1.student_id) 
            or (ref_0.student_id LIKE
-- 890060908
 ref_1.student_id2)) 
          or ((ref_1.student_id >=
-- 879683501
 ref_0.student_id) 
            or (ref_0.student_id2 is not NULL))) as subq_0
  where (subq_0.c15 >=
-- 879683501
 case when EXISTS (
          select  
              subq_0.c10 as c0, 
              ref_4.student_id as c1, 
              ref_4.student_id2 as c2, 
              ref_4.student_id as c3, 
              ref_4.student_id as c4, 
              ref_4.student_id2 as c5, 
              subq_0.c2 as c6, 
              subq_0.c7 as c7, 
              subq_0.c18 as c8, 
              subq_0.c12 as c9, 
              ref_4.student_id as c10, 
              (select student_id2 from students)
                 as c11, 
              ref_4.student_id as c12, 
              subq_0.c10 as c13, 
              subq_0.c20 as c14, 
              subq_0.c16 as c15
            from 
              students as ref_4
            where (1<>1)) then subq_0.c12 else subq_0.c12 end
        ) 
    and (subq_0.c10 is NULL))
select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_6.c0 as c0
        from 
          jennifer_0 as ref_5
                left join jennifer_0 as ref_6
                on ((select student_id from students)
                       >=
-- 879683501
 cast(null as DOUBLE))
              right join students as ref_7
              on (ref_7.student_id <
-- 243444543
 ref_7.student_id)
            right join students as ref_8
                inner join students as ref_9
                on (ref_8.student_id >=
-- 879683501
 ref_9.student_id)
              right join jennifer_0 as ref_10
              on (ref_8.student_id <=
-- 2045064825
 ref_9.student_id)
            on (ref_8.student_id LIKE
-- 890060908
 ref_7.student_id2)
        where ref_7.student_id MOD
-- 355126162
 ref_7.student_id) as subq_1
  where cast(nullif(cast(null as DOUBLE),
      (select student_id from students)
        ) as DOUBLE) LIKE
-- 890060908
 cast(null as TEXT)
