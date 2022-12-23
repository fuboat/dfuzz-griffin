WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0
  from 
    students as ref_0
  where (select student_id from students)
       ==
-- 1570635726
 ref_0.student_id), 

jennifer_1 AS (select  
    ref_1.student_id as c0, 
    ref_1.student_id2 as c1, 
    ref_1.student_id2 as c2, 
    ref_1.student_id2 as c3, 
    ref_1.student_id2 as c4, 
    83 as c5, 
    ref_1.student_id2 as c6
  from 
    students as ref_1
  where (select student_id from students)
       !=
-- 1655440581
 ref_1.student_id), 

jennifer_2 AS (select  
    subq_0.c4 as c0, 
    subq_0.c7 as c1, 
    subq_0.c3 as c2, 
    subq_0.c1 as c3, 
    subq_0.c7 as c4, 
    subq_0.c2 as c5, 
    case when subq_0.c6 LIKE
-- 1895861096
 subq_0.c5 then subq_0.c7 else subq_0.c7 end
       as c6, 
    subq_0.c10 as c7, 
    subq_0.c5 as c8
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id as c5, 
          ref_2.student_id as c6, 
          ref_2.student_id2 as c7, 
          ref_2.student_id2 as c8, 
          40 as c9, 
          case when EXISTS (
              select  
                  18 as c0, 
                  ref_3.student_id2 as c1, 
                  ref_2.student_id as c2, 
                  ref_2.student_id2 as c3, 
                  ref_2.student_id as c4, 
                  ref_3.student_id2 as c5, 
                  ref_2.student_id2 as c6
                from 
                  students as ref_3
                where (select student_id from students)
                     LIKE
-- 437613210
 ref_3.student_id2) then ref_2.student_id else ref_2.student_id end
             as c10
        from 
          students as ref_2
        where ref_2.student_id2 is not NULL) as subq_0
  where (subq_0.c5 >
-- 387485478
 case when subq_0.c2 <
-- 1814414250
 subq_0.c10 then subq_0.c10 else subq_0.c10 end
        ) 
    or (case when subq_0.c3 LIKE
-- 90421335
 subq_0.c5 then subq_0.c10 else subq_0.c10 end
         <=
-- 1022185703
 cast(nullif(subq_0.c6,
        subq_0.c0) as DOUBLE))), 

jennifer_3 AS (select  
    25 as c0
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id as c3
        from 
          students as ref_4
        where EXISTS (
          select  
              ref_5.student_id2 as c0
            from 
              students as ref_5
            where (select student_id2 from students)
                 LIKE
-- 1285461672
 ref_5.student_id2)) as subq_1
  where subq_1.c1 <
-- 1814414250
 subq_1.c3)
select  
    subq_2.c3 as c0, 
    subq_2.c6 as c1, 
    subq_2.c5 as c2
  from 
    (select  
          ref_7.student_id as c0, 
          3 as c1, 
          ref_7.student_id2 as c2, 
          ref_6.c0 as c3, 
          ref_6.c0 as c4, 
          ref_9.student_id as c5, 
          ref_8.c5 as c6, 
          ref_6.c0 as c7
        from 
          jennifer_3 as ref_6
                left join students as ref_7
                on ((1=1))
              inner join jennifer_2 as ref_8
              on ((1<>1))
            inner join students as ref_9
            on (ref_6.c0 is not NULL)
        where cast(coalesce(ref_8.c7,
            ref_9.student_id) as DOUBLE) LIKE
-- 437613210
 ref_7.student_id2) as subq_2
  where (subq_2.c6 MOD
-- 1914603038
 subq_2.c6) 
    and (subq_2.c1 is NULL)
