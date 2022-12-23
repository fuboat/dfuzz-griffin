WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id2 as c1, 
    ref_0.student_id as c2, 
    (select student_id from students)
       as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id2 as c5, 
    ref_0.student_id2 as c6, 
    ref_0.student_id2 as c7, 
    (select student_id2 from students)
       as c8, 
    case when ref_0.student_id2 is NULL then ref_0.student_id2 else ref_0.student_id2 end
       as c9, 
    ref_0.student_id as c10
  from 
    students as ref_0
  where ref_0.student_id is NULL), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    (select student_id from students)
       as c4
  from 
    (select  
          case when EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students as ref_2
                where ref_2.student_id LIKE
-- 460016079
 ref_2.student_id) then subq_0.c3 else subq_0.c3 end
             as c0
        from 
          (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id2 as c1, 
                34 as c2, 
                ref_1.student_id as c3
              from 
                students as ref_1
              where (select student_id from students)
                   <>
-- 1217069677
 ref_1.student_id) as subq_0
        where subq_0.c0 is NULL) as subq_1
  where (((cast(null as TEXT) LIKE
-- 1347616303
 cast(null as TEXT)) 
        or (cast(null as TEXT) LIKE
-- 1347616303
 (select student_id2 from students)
            )) 
      or (subq_1.c0 <>
-- 1217069677
 subq_1.c0)) 
    and (subq_1.c0 =
-- 1488201427
 cast(coalesce((select student_id from students)
          ,
        case when (1=1) then subq_1.c0 else subq_1.c0 end
          ) as DOUBLE)))
select  
    ref_7.student_id2 as c0
  from 
    (select  
            ref_3.c2 as c0, 
            ref_3.c3 as c1
          from 
            jennifer_1 as ref_3
          where (1<>1)) as subq_2
      right join jennifer_0 as ref_4
            inner join jennifer_1 as ref_5
            on (ref_4.c3 = ref_5.c0 )
          inner join jennifer_0 as ref_6
            inner join students as ref_7
            on ((1<>1))
          on ((1=1))
        left join students as ref_8
          left join students as ref_9
          on (cast(null as TEXT) LIKE
-- 1347616303
 ref_8.student_id2)
        on (ref_6.c4 MOD
-- 1219267474
 ref_4.c0)
      on (ref_5.c1 MOD
-- 1219267474
 ref_6.c2)
  where subq_2.c0 MOD
-- 1219267474
 ref_6.c2
