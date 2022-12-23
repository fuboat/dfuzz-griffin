WITH 
jennifer_0 AS (select  
    IFNULL
-- 1905666068
(
      cast(subq_0.c2 as DOUBLE),
      cast(subq_0.c22 as TEXT)) as c0
  from 
    (select  
          37 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          17 as c10, 
          ref_0.student_id as c11, 
          ref_0.student_id2 as c12, 
          ref_0.student_id as c13, 
          case when ref_0.student_id is not NULL then ref_0.student_id2 else ref_0.student_id2 end
             as c14, 
          ref_0.student_id as c15, 
          ref_0.student_id2 as c16, 
          ref_0.student_id2 as c17, 
          ref_0.student_id2 as c18, 
          ref_0.student_id as c19, 
          ref_0.student_id as c20, 
          case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id as c2
                from 
                  students as ref_1
                where (ref_0.student_id LIKE
-- 1159009628
 ref_1.student_id) 
                  and ((ref_1.student_id2 is not NULL) 
                    and ((ref_0.student_id is not NULL) 
                      or (cast(null as TEXT) LIKE
-- 629116052
 ref_1.student_id2)))) then ref_0.student_id else ref_0.student_id end
             as c21, 
          ref_0.student_id2 as c22, 
          ref_0.student_id2 as c23, 
          ref_0.student_id2 as c24, 
          (select student_id2 from students)
             as c25, 
          ref_0.student_id2 as c26, 
          ref_0.student_id as c27, 
          ref_0.student_id as c28, 
          ref_0.student_id2 as c29, 
          ref_0.student_id2 as c30, 
          ref_0.student_id2 as c31
        from 
          students as ref_0
        where (ref_0.student_id <
-- 802333329
 ref_0.student_id) 
          and (ref_0.student_id MOD
-- 1544928980
 ref_0.student_id)) as subq_0
  where ((((subq_0.c27 ==
-- 589494289
 subq_0.c21) 
          or (subq_0.c6 <>
-- 1129643180
 subq_0.c28)) 
        and (subq_0.c11 <=
-- 371752385
 subq_0.c21)) 
      or (subq_0.c2 <
-- 802333329
 subq_0.c6)) 
    and (subq_0.c25 is NULL))
select  
    case when (1=1) then 50 else 50 end
       as c0, 
    ref_2.c0 as c1, 
    ref_2.c0 as c2
  from 
    jennifer_0 as ref_2
      right join jennifer_0 as ref_3
      on (ref_3.c0 is not NULL)
  where ref_2.c0 LIKE
-- 629116052
 cast(null as TEXT)
