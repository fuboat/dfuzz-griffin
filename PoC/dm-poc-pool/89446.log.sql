WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c3 as c1, 
    subq_0.c5 as c2, 
    subq_0.c5 as c3, 
    subq_0.c5 as c4
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          (select student_id2 from students)
             as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 890117155
 ref_0.student_id) as subq_0
  where subq_0.c3 <
-- 412164681
 case when (1<>1) then subq_0.c6 else subq_0.c6 end
      ), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    subq_1.c0 as c2
  from 
    (select  
          case when ((ref_2.student_id <=
-- 109987193
 ref_2.student_id) 
                or (ref_2.student_id ==
-- 646346768
 ref_2.student_id)) 
              or (EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    ref_2.student_id as c1, 
                    ref_2.student_id2 as c2, 
                    ref_2.student_id as c3, 
                    ref_2.student_id2 as c4, 
                    ref_2.student_id2 as c5, 
                    ref_3.student_id2 as c6, 
                    ref_2.student_id2 as c7, 
                    ref_3.student_id2 as c8, 
                    ref_3.student_id as c9, 
                    ref_3.student_id2 as c10
                  from 
                    students as ref_3
                  where (((1=1)) 
                      or ((ref_3.student_id2 is not NULL) 
                        and (ref_3.student_id MOD
-- 439148632
 ref_3.student_id))) 
                    or ((ref_3.student_id2 LIKE
-- 496387191
 ref_3.student_id2) 
                      and ((select student_id from students)
                           <
-- 412164681
 ref_3.student_id)))) then ref_2.student_id2 else ref_2.student_id2 end
             as c0, 
          (select student_id2 from students)
             as c1
        from 
          students as ref_2
        where ref_2.student_id2 LIKE
-- 496387191
 ref_2.student_id2) as subq_1
  where cast(nullif(CONCAT
-- 1659861792
(
        cast((select student_id from students)
           as DOUBLE),
        cast(subq_1.c0 as TEXT)),
      case when EXISTS (
          select  
              ref_4.student_id as c0, 
              81 as c1, 
              ref_4.student_id2 as c2, 
              ref_4.student_id as c3, 
              subq_1.c0 as c4, 
              subq_1.c0 as c5, 
              subq_1.c1 as c6, 
              ref_4.student_id as c7, 
              subq_1.c1 as c8, 
              ref_4.student_id2 as c9, 
              subq_1.c1 as c10, 
              ref_4.student_id2 as c11, 
              subq_1.c0 as c12, 
              subq_1.c1 as c13, 
              ref_4.student_id2 as c14, 
              ref_4.student_id2 as c15, 
              subq_1.c1 as c16, 
              subq_1.c0 as c17, 
              ref_4.student_id2 as c18, 
              ref_4.student_id2 as c19, 
              ref_4.student_id2 as c20, 
              ref_4.student_id as c21, 
              subq_1.c0 as c22, 
              subq_1.c1 as c23, 
              ref_4.student_id as c24, 
              subq_1.c0 as c25, 
              ref_4.student_id2 as c26, 
              ref_4.student_id2 as c27, 
              ref_4.student_id as c28, 
              91 as c29
            from 
              students as ref_4
            where ref_4.student_id LIKE
-- 890117155
 ref_4.student_id) then (select student_id from students)
           else (select student_id from students)
           end
        ) as DOUBLE) >=
-- 1500758826
 (select student_id from students)
      )
select  
    subq_3.c0 as c0, 
    (select student_id from students)
       as c1, 
    subq_3.c0 as c2, 
    subq_2.c2 as c3, 
    RTRIM
-- 5176239
(
      cast(subq_2.c2 as TEXT),
      cast(subq_2.c1 as DOUBLE)) as c4
  from 
    students as ref_5
      right join (select  
              ref_6.student_id as c0, 
              ref_6.student_id as c1, 
              ref_6.student_id2 as c2
            from 
              students as ref_6
            where EXISTS (
              select  
                  ref_7.c4 as c0, 
                  ref_7.c4 as c1, 
                  ref_6.student_id2 as c2, 
                  ref_7.c0 as c3, 
                  89 as c4, 
                  ref_6.student_id2 as c5, 
                  ref_7.c0 as c6, 
                  ref_7.c2 as c7, 
                  83 as c8, 
                  ref_7.c3 as c9, 
                  ref_6.student_id2 as c10
                from 
                  jennifer_0 as ref_7
                where ref_6.student_id is NULL)) as subq_2
        inner join (select  
              ref_8.c0 as c0
            from 
              jennifer_1 as ref_8
            where ref_8.c1 is not NULL) as subq_3
        on (((1<>1)) 
            or (subq_2.c1 =
-- 1519497247
 (select student_id from students)
                ))
      on (ref_5.student_id2 is NULL)
  where (subq_3.c0 is NULL) 
    or (SPACE
-- 836881504
(
        cast(ref_5.student_id as DOUBLE)) !=
-- 650868717
 ref_5.student_id)
