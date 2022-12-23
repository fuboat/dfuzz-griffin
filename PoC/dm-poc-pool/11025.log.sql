WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          ref_0.student_id as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_1
                where (ref_1.student_id2 LIKE
-- 11441280
 ref_0.student_id) 
                  or ((select student_id from students)
                       LIKE
-- 2038343554
 ref_0.student_id2)) then ref_0.student_id else ref_0.student_id end
             as c1
        from 
          students as ref_0
        where (ref_0.student_id <
-- 2000235873
 ref_0.student_id) 
          or (EXISTS (
            select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1, 
                ref_2.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id as c5, 
                ref_0.student_id2 as c6
              from 
                students as ref_2
              where cast(null as DOUBLE) >=
-- 766065594
 ref_2.student_id))) as subq_0
  where ((EXISTS (
        select  
            ref_3.student_id as c0, 
            subq_0.c0 as c1, 
            ref_3.student_id2 as c2, 
            subq_0.c0 as c3, 
            subq_0.c1 as c4, 
            subq_0.c1 as c5, 
            (select student_id from students)
               as c6, 
            ref_3.student_id2 as c7, 
            ref_3.student_id as c8, 
            ref_3.student_id as c9, 
            subq_0.c0 as c10, 
            ref_3.student_id2 as c11, 
            ref_3.student_id2 as c12
          from 
            students as ref_3
          where subq_0.c0 >=
-- 766065594
 subq_0.c1)) 
      or (subq_0.c1 LIKE
-- 2038343554
 LOWER
-- 1867996888
(
          cast(cast(null as TEXT) as TEXT)))) 
    or ((1<>1)))
select  
    ref_7.c0 as c0, 
    ref_7.c0 as c1, 
    ref_4.c0 as c2, 
    ref_6.c0 as c3, 
    ref_4.c0 as c4, 
    COALESCE
-- 508741387
(
      cast(case when ref_4.c0 <=
-- 1275102951
 ref_6.c0 then ref_6.c0 else ref_6.c0 end
         as DOUBLE)) as c5, 
    ref_4.c0 as c6, 
    (select student_id2 from students)
       as c7, 
    ref_7.c0 as c8, 
    ref_5.student_id as c9, 
    ref_5.student_id as c10, 
    ref_6.c0 as c11, 
    ref_5.student_id as c12, 
    ref_6.c0 as c13, 
    96 as c14
  from 
    jennifer_0 as ref_4
      left join students as ref_5
        right join jennifer_0 as ref_6
          inner join jennifer_0 as ref_7
          on (ref_6.c0 <>
-- 1519505264
 ref_7.c0)
        on (ref_5.student_id = ref_6.c0 )
      on (ref_7.c0 LIKE
-- 1603104769
 ref_5.student_id)
  where (ref_7.c0 is NULL) 
    or (ref_7.c0 <>
-- 1519505264
 ref_6.c0)
