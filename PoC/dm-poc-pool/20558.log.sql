WITH 
jennifer_0 AS (select  
    subq_0.c10 as c0
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id as c10, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id as c1, 
                  (select student_id from students)
                     as c2, 
                  ref_1.student_id as c3, 
                  ref_0.student_id as c4, 
                  46 as c5, 
                  ref_1.student_id as c6, 
                  ref_1.student_id as c7, 
                  40 as c8, 
                  ref_0.student_id as c9, 
                  ref_0.student_id as c10
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 1114646704
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id as c13, 
          ref_0.student_id as c14, 
          ref_0.student_id as c15, 
          ref_0.student_id as c16
        from 
          students as ref_0
        where ref_0.student_id >=
-- 2089816339
 ref_0.student_id) as subq_0
  where case when subq_0.c0 LIKE
-- 1114646704
 subq_0.c5 then case when subq_0.c13 <
-- 1142930164
 LEN
-- 1659373349
(
            cast(subq_0.c6 as DOUBLE)) then case when subq_0.c14 =
-- 64564349
 subq_0.c8 then subq_0.c11 else subq_0.c11 end
           else case when subq_0.c14 =
-- 64564349
 subq_0.c8 then subq_0.c11 else subq_0.c11 end
           end
         else case when subq_0.c13 <
-- 1142930164
 LEN
-- 1659373349
(
            cast(subq_0.c6 as DOUBLE)) then case when subq_0.c14 =
-- 64564349
 subq_0.c8 then subq_0.c11 else subq_0.c11 end
           else case when subq_0.c14 =
-- 64564349
 subq_0.c8 then subq_0.c11 else subq_0.c11 end
           end
         end
       >
-- 689442530
 subq_0.c12)
select  
    ref_3.student_id as c0, 
    cast(coalesce(ref_2.c0,
      ref_3.student_id) as DOUBLE) as c1, 
    ref_7.student_id as c2, 
    ref_4.c0 as c3, 
    ref_9.student_id as c4, 
    5 as c5, 
    ref_2.c0 as c6
  from 
    jennifer_0 as ref_2
      right join students as ref_3
          inner join jennifer_0 as ref_4
            left join students as ref_5
              inner join students as ref_6
                inner join students as ref_7
                on (ref_6.student_id is NULL)
              on (ref_5.student_id <
-- 1142930164
 ref_6.student_id)
            on ((EXISTS (
                  select  
                      ref_5.student_id as c0
                    from 
                      students as ref_8
                    where (1=1))) 
                and (ref_7.student_id is NULL))
          on ((1=1))
        inner join students as ref_9
        on (ref_9.student_id LIKE
-- 1114646704
 ref_3.student_id)
      on ((ref_3.student_id MOD
-- 1316953165
 ref_2.c0) 
          and (ref_4.c0 =
-- 64564349
 ref_3.student_id))
  where 77 is NULL
