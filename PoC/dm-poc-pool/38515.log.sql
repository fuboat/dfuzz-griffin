WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    99 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4, 
    86 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    17 as c8
  from 
    (select  
          ref_0.student_id as c0, 
          ref_1.student_id as c1
        from 
          students as ref_0
            left join students as ref_1
            on ((ref_0.student_id =
-- 188043983
 ref_0.student_id) 
                and (ref_0.student_id2 LIKE
-- 1189256387
 ref_0.student_id))
        where (1<>1)) as subq_0
  where (subq_0.c0 >=
-- 879683501
 subq_0.c1) 
    and (EXISTS (
      select  
          subq_0.c1 as c0, 
          REPLACE
-- 112718116
(
            cast(subq_0.c0 as DOUBLE),
            cast(ref_2.student_id2 as TEXT)) as c1, 
          ref_2.student_id2 as c2, 
          subq_0.c0 as c3
        from 
          students as ref_2
        where ref_2.student_id <>
-- 159897004
 subq_0.c0))), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2
  from 
    (select  
          ref_3.student_id as c0, 
          ref_3.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_4.student_id2 as c0, 
                  ref_4.student_id as c1, 
                  ref_4.student_id as c2, 
                  ref_3.student_id2 as c3, 
                  ref_3.student_id2 as c4, 
                  ref_3.student_id as c5
                from 
                  students as ref_4
                where ref_4.student_id2 LIKE
-- 1769615304
 ref_4.student_id2) then ref_3.student_id2 else ref_3.student_id2 end
             as c2
        from 
          students as ref_3
        where (ref_3.student_id <=
-- 2045064825
 ref_3.student_id) 
          and (ref_3.student_id2 is NULL)) as subq_1
  where (((subq_1.c1 is not NULL) 
        and (subq_1.c2 LIKE
-- 1769615304
 cast(null as TEXT))) 
      and (((subq_1.c0 <=
-- 2045064825
 subq_1.c0) 
          or (subq_1.c2 is not NULL)) 
        or ((subq_1.c1 is NULL) 
          or (EXISTS (
            select  
                ref_5.student_id2 as c0, 
                ref_5.student_id2 as c1, 
                5 as c2, 
                subq_1.c2 as c3, 
                subq_1.c0 as c4, 
                (select student_id2 from students)
                   as c5, 
                subq_1.c2 as c6, 
                ref_5.student_id as c7, 
                subq_1.c1 as c8, 
                subq_1.c0 as c9, 
                ref_5.student_id2 as c10
              from 
                students as ref_5
              where ref_5.student_id <>
-- 159897004
 ref_5.student_id))))) 
    or ((subq_1.c1 LIKE
-- 1769615304
 subq_1.c2) 
      and (subq_1.c2 is not NULL)))
select  
    (select student_id2 from students)
       as c0
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_7.c5 as c1, 
            ref_8.c2 as c2, 
            ref_6.c2 as c3, 
            ref_7.c8 as c4, 
            (select student_id2 from students)
               as c5, 
            ref_6.c2 as c6
          from 
            jennifer_1 as ref_6
              left join jennifer_0 as ref_7
                right join jennifer_1 as ref_8
                on (((1<>1)) 
                    or (ref_8.c2 LIKE
-- 1189256387
 ref_7.c3))
              on (ref_6.c1 LIKE
-- 1769615304
 ref_6.c2)
          where (select student_id from students)
               MOD
-- 355126162
 ref_7.c3) as subq_2
      inner join jennifer_0 as ref_9
      on ((1=1))
  where (subq_2.c2 is not NULL) 
    and (ref_9.c7 >=
-- 879683501
 case when (ref_9.c6 =
-- 188043983
 ref_9.c7) 
          and ((1<>1)) then ref_9.c2 else ref_9.c2 end
        )
