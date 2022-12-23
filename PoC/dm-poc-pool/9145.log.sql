WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    case when subq_0.c0 <
-- 412164681
 RPAD
-- 1784273487
(
          cast(cast(null as TEXT) as TEXT),
          cast((select student_id from students)
             as DOUBLE)) then subq_0.c0 else subq_0.c0 end
       as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    (select student_id2 from students)
       as c5, 
    cast(coalesce(subq_0.c0,
      subq_0.c0) as DOUBLE) as c6
  from 
    (select  
          ref_0.student_id as c0
        from 
          students as ref_0
        where ((1<>1)) 
          and ((1<>1))) as subq_0
  where (subq_0.c0 =
-- 1519497247
 subq_0.c0) 
    or (subq_0.c0 is not NULL)), 

jennifer_1 AS (select  
    subq_1.c1 as c0
  from 
    (select  
          ref_3.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_3.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_2.student_id2 as c4
                from 
                  students as ref_4
                where (ref_1.student_id LIKE
-- 1870464947
 ref_3.student_id2) 
                  or (ref_1.student_id <>
-- 1931875017
 ref_2.student_id)) then ref_2.student_id else ref_2.student_id end
             as c1
        from 
          students as ref_1
            left join students as ref_2
              inner join students as ref_3
              on (ref_2.student_id ==
-- 646346768
 (select student_id from students)
                    )
            on (((ref_3.student_id2 is not NULL) 
                  and ((1<>1))) 
                or (ref_3.student_id !=
-- 650868717
 ref_3.student_id))
        where (ref_1.student_id =
-- 1519497247
 ref_3.student_id) 
          or (ref_3.student_id !=
-- 650868717
 cast(null as DOUBLE))) as subq_1
  where subq_1.c1 <=
-- 109987193
 subq_1.c1)
select  
    66 as c0
  from 
    (select  
          ref_5.c0 as c0, 
          ref_5.c0 as c1, 
          ref_5.c0 as c2, 
          ref_5.c0 as c3, 
          ref_5.c0 as c4, 
          ref_5.c0 as c5, 
          ref_5.c0 as c6
        from 
          jennifer_1 as ref_5
        where EXISTS (
          select  
              ref_5.c0 as c0, 
              ref_6.c0 as c1, 
              ref_6.c0 as c2, 
              ref_6.c0 as c3, 
              ref_5.c0 as c4, 
              ref_5.c0 as c5, 
              ref_6.c0 as c6
            from 
              jennifer_1 as ref_6
            where ref_5.c0 <
-- 412164681
 ref_5.c0)) as subq_2
  where subq_2.c5 is NULL
