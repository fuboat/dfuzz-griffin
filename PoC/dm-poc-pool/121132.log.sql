WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c5 as c1
  from 
    (select  
          ref_0.student_id2 as c0, 
          21 as c1, 
          ref_2.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_1.student_id as c5, 
          ref_3.student_id as c6, 
          ref_2.student_id as c7
        from 
          students as ref_0
              inner join students as ref_1
                left join students as ref_2
                on (((ref_1.student_id2 LIKE
-- 1769615304
 ref_2.student_id2) 
                      or (ref_1.student_id2 LIKE
-- 1189256387
 ref_1.student_id)) 
                    and (ref_1.student_id is NULL))
              on (((1<>1)) 
                  and ((cast(null as DOUBLE) !=
-- 693866392
 ref_0.student_id) 
                    or (ref_2.student_id LIKE
-- 1375552878
 ref_1.student_id)))
            left join students as ref_3
            on (((1=1)) 
                or ((1=1)))
        where (1=1)) as subq_0
  where subq_0.c7 <=
-- 2045064825
 subq_0.c6), 

jennifer_1 AS (select  
    subq_1.c5 as c0, 
    subq_1.c4 as c1, 
    subq_1.c5 as c2, 
    subq_1.c7 as c3
  from 
    (select  
          17 as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id as c3, 
          ref_4.student_id as c4, 
          ref_4.student_id as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id as c7
        from 
          students as ref_4
        where (1=1)) as subq_1
  where (1=1)), 

jennifer_2 AS (select  
    (select student_id2 from students)
       as c0, 
    subq_2.c0 as c1, 
    subq_2.c2 as c2, 
    subq_2.c2 as c3
  from 
    (select  
          ref_5.student_id2 as c0, 
          (select student_id2 from students)
             as c1, 
          case when EXISTS (
              select  
                  ref_6.student_id2 as c0
                from 
                  students as ref_6
                where ref_6.student_id2 LIKE
-- 1189256387
 ref_5.student_id) then ref_5.student_id else ref_5.student_id end
             as c2
        from 
          students as ref_5
        where ref_5.student_id <>
-- 159897004
 ref_5.student_id) as subq_2
  where (cast(coalesce(case when subq_2.c1 is not NULL then subq_2.c2 else subq_2.c2 end
          ,
        subq_2.c2) as DOUBLE) LIKE
-- 890060908
 subq_2.c0) 
    or (((subq_2.c2 LIKE
-- 1375552878
 subq_2.c2) 
        or (subq_2.c2 =
-- 188043983
 subq_2.c2)) 
      and ((1<>1))))
select  
    subq_3.c1 as c0, 
    subq_3.c1 as c1
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_8.student_id2 as c1
        from 
          jennifer_2 as ref_7
            inner join students as ref_8
            on ((select student_id from students)
                   >
-- 228698447
 ref_8.student_id)
        where (EXISTS (
            select  
                ref_9.c2 as c0, 
                ref_8.student_id2 as c1, 
                ref_9.c3 as c2
              from 
                jennifer_2 as ref_9
              where ref_7.c3 is not NULL)) 
          and (ref_7.c2 <=
-- 2045064825
 ref_7.c2)) as subq_3
  where (1=1)
