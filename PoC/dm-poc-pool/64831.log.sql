WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0
  from 
    students as ref_0
  where ref_0.student_id >=
-- 879683501
 cast(coalesce(ref_0.student_id,
      ref_0.student_id) as DOUBLE)), 

jennifer_1 AS (select  
    ref_5.student_id2 as c0
  from 
    (select  
            ref_2.student_id as c0, 
            ref_1.student_id as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id2 as c3, 
            (select student_id from students)
               as c4
          from 
            students as ref_1
              left join students as ref_2
              on ((ref_1.student_id >
-- 228698447
 ref_1.student_id) 
                  and ((cast(null as DOUBLE) LIKE
-- 1375552878
 ref_2.student_id) 
                    and ((1<>1))))
          where EXISTS (
            select  
                ref_3.student_id as c0, 
                ref_3.student_id as c1, 
                ref_2.student_id2 as c2
              from 
                students as ref_3
              where ref_2.student_id2 is not NULL)) as subq_0
      left join students as ref_4
        left join students as ref_5
        on ((1<>1))
      on (subq_0.c0 <
-- 243444543
 subq_0.c4)
  where ref_5.student_id is NULL), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    case when (1=1) then subq_1.c0 else subq_1.c0 end
       as c2, 
    (select student_id2 from students)
       as c3, 
    subq_1.c0 as c4, 
    subq_1.c1 as c5, 
    38 as c6, 
    78 as c7, 
    subq_1.c0 as c8, 
    subq_1.c1 as c9, 
    subq_1.c1 as c10, 
    (select student_id from students)
       as c11, 
    subq_1.c0 as c12
  from 
    (select  
          case when EXISTS (
              select  
                  ref_7.student_id2 as c0, 
                  ref_7.student_id2 as c1, 
                  ref_7.student_id2 as c2, 
                  ref_6.student_id2 as c3, 
                  ref_7.student_id2 as c4, 
                  ref_6.student_id as c5, 
                  ref_6.student_id as c6, 
                  (select student_id from students)
                     as c7, 
                  ref_7.student_id2 as c8, 
                  ref_7.student_id2 as c9
                from 
                  students as ref_7
                where ref_7.student_id LIKE
-- 1375552878
 ref_6.student_id) then ref_6.student_id else ref_6.student_id end
             as c0, 
          (select student_id from students)
             as c1
        from 
          students as ref_6
        where ref_6.student_id2 LIKE
-- 1189256387
 ref_6.student_id) as subq_1
  where EXISTS (
    select  
        ref_8.student_id as c0, 
        subq_1.c1 as c1, 
        ref_8.student_id2 as c2, 
        subq_1.c0 as c3, 
        subq_1.c1 as c4, 
        subq_1.c0 as c5, 
        subq_1.c0 as c6
      from 
        students as ref_8
      where ((ref_8.student_id2 is not NULL) 
          or (ref_8.student_id is not NULL)) 
        or ((1=1))))
select  
    subq_2.c0 as c0, 
    subq_3.c2 as c1
  from 
    (select  
            ref_11.c0 as c0
          from 
            students as ref_9
                left join jennifer_0 as ref_10
                on (((1<>1)) 
                    or (ref_9.student_id <
-- 243444543
 ref_10.c0))
              left join jennifer_0 as ref_11
              on (ref_10.c0 = ref_11.c0 )
          where (EXISTS (
              select  
                  ref_9.student_id as c0, 
                  ref_11.c0 as c1
                from 
                  students as ref_12
                where ref_9.student_id2 LIKE
-- 1769615304
 cast(null as TEXT))) 
            and (ref_11.c0 !=
-- 693866392
 ref_11.c0)) as subq_2
      left join (select  
            ref_13.c0 as c0, 
            ref_13.c0 as c1, 
            ref_13.c0 as c2, 
            ref_13.c0 as c3
          from 
            jennifer_0 as ref_13
          where EXISTS (
            select  
                ref_14.c5 as c0
              from 
                jennifer_2 as ref_14
                  inner join jennifer_1 as ref_15
                  on (ref_14.c12 MOD
-- 355126162
 ref_14.c12)
              where (ref_14.c2 >
-- 228698447
 ref_14.c10) 
                or (ref_14.c9 LIKE
-- 890060908
 ref_15.c0))) as subq_3
      on (subq_2.c0 = subq_3.c0 )
  where subq_3.c3 !=
-- 693866392
 subq_3.c1
