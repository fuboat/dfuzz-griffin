WITH 
jennifer_0 AS (select  
    ref_1.student_id2 as c0
  from 
    students as ref_0
      inner join students as ref_1
      on (ref_0.student_id = ref_1.student_id )
  where ref_1.student_id >
-- 1281957436
 ref_0.student_id), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3
  from 
    (select  
          case when EXISTS (
              select  
                  ref_3.student_id as c0
                from 
                  students as ref_3
                where ref_3.student_id LIKE
-- 1648609
 ref_2.student_id) then 23 else 23 end
             as c0
        from 
          students as ref_2
        where ref_2.student_id !=
-- 1591776790
 ref_2.student_id) as subq_0
  where RTRIM
-- 1865987415
(
      cast(case when (cast(null as TEXT) LIKE
-- 689155066
 cast(null as TEXT)) 
          or ((select student_id from students)
               !=
-- 1591776790
 (select student_id from students)
              ) then (select student_id from students)
           else (select student_id from students)
           end
         as DOUBLE),
      cast(cast(null as DOUBLE) as DOUBLE)) <=
-- 813592586
 TAN
-- 2132719348
(
      cast(case when EXISTS (
          select  
              ref_4.student_id2 as c0, 
              subq_0.c0 as c1
            from 
              students as ref_4
            where subq_0.c0 is not NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
         as DOUBLE)))
select  
    subq_1.c3 as c0, 
    (select student_id from students)
       as c1
  from 
    (select  
          ref_7.student_id as c0, 
          (select student_id2 from students)
             as c1, 
          ref_6.c0 as c2, 
          69 as c3, 
          ref_7.student_id as c4
        from 
          students as ref_5
              inner join jennifer_1 as ref_6
                inner join students as ref_7
                on (ref_7.student_id >=
-- 701807124
 ref_7.student_id)
              on (ref_5.student_id = ref_7.student_id )
            inner join students as ref_8
            on (ref_7.student_id = ref_8.student_id )
        where (EXISTS (
            select  
                ref_6.c1 as c0, 
                ref_8.student_id as c1, 
                37 as c2, 
                ref_8.student_id as c3, 
                ref_9.c3 as c4, 
                ref_8.student_id as c5, 
                (select student_id2 from students)
                   as c6, 
                ref_5.student_id2 as c7
              from 
                jennifer_1 as ref_9
              where ref_8.student_id <=
-- 813592586
 ref_8.student_id)) 
          or (ref_8.student_id >=
-- 701807124
 ref_7.student_id)) as subq_1
  where subq_1.c3 is NULL
