WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c5 as c1, 
    case when subq_0.c5 >
-- 1262129793
 subq_0.c5 then subq_0.c2 else subq_0.c2 end
       as c2, 
    subq_0.c0 as c3, 
    subq_0.c5 as c4, 
    subq_0.c5 as c5
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where (ref_0.student_id !=
-- 1668794409
 ref_0.student_id) 
          or (ref_0.student_id <
-- 1794027639
 ref_0.student_id)) as subq_0
  where (subq_0.c5 MOD
-- 203684112
 subq_0.c5) 
    and (subq_0.c3 >=
-- 869635587
 subq_0.c3)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    case when subq_1.c1 is not NULL then subq_1.c1 else subq_1.c1 end
       as c1, 
    subq_1.c0 as c2, 
    subq_1.c1 as c3
  from 
    (select  
          RTRIM
-- 235601070
(
            cast((select student_id2 from students)
               as TEXT)) as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_2.student_id2 as c1, 
                  (select student_id2 from students)
                     as c2, 
                  ref_3.student_id as c3
                from 
                  students as ref_3
                where ref_1.student_id2 LIKE
-- 1371195941
 ref_1.student_id) then ref_2.student_id else ref_2.student_id end
             as c1
        from 
          students as ref_1
            left join students as ref_2
            on (ref_2.student_id2 is not NULL)
        where ref_2.student_id >=
-- 869635587
 (select student_id from students)
            ) as subq_1
  where case when (1=1) then COS
-- 467847177
(
        cast(subq_1.c1 as DOUBLE)) else COS
-- 467847177
(
        cast(subq_1.c1 as DOUBLE)) end
       >=
-- 869635587
 (select student_id from students)
      ), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c1 as c1, 
    subq_2.c1 as c2
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id2 as c1
        from 
          students as ref_4
            left join students as ref_5
            on (ref_5.student_id <>
-- 427107603
 ref_4.student_id)
        where (1<>1)) as subq_2
  where (1=1))
select  
    subq_3.c1 as c0
  from 
    (select  
          (select student_id from students)
             as c0, 
          SUBSTRING
-- 1680615222
(
            cast(ref_6.c5 as DOUBLE)) as c1
        from 
          jennifer_0 as ref_6
            left join jennifer_1 as ref_7
                inner join jennifer_1 as ref_8
                on (ref_7.c3 = ref_8.c0 )
              left join jennifer_0 as ref_9
              on (ref_7.c1 = ref_9.c1 )
            on ((1=1))
        where (select student_id from students)
             >=
-- 869635587
 ref_9.c1) as subq_3
  where (1<>1)
