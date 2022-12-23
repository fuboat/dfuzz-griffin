WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id as c3, 
                  71 as c4, 
                  ref_1.student_id2 as c5, 
                  ref_0.student_id2 as c6, 
                  100 as c7, 
                  ref_0.student_id2 as c8, 
                  ref_1.student_id as c9, 
                  ref_0.student_id2 as c10, 
                  ref_1.student_id2 as c11, 
                  ref_0.student_id as c12
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 481387902
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_0
        where ((1<>1)) 
          and (ref_0.student_id MOD
-- 1135386147
 ref_0.student_id)) as subq_0
  where (((1=1)) 
      and (subq_0.c3 >=
-- 861746410
 case when subq_0.c1 is NULL then subq_0.c3 else subq_0.c3 end
          )) 
    and (subq_0.c3 >
-- 270617569
 subq_0.c3))
select  
    subq_1.c4 as c0, 
    subq_1.c2 as c1, 
    subq_1.c3 as c2, 
    COALESCE
-- 1184726095
(
      cast(subq_1.c3 as DOUBLE),
      cast(subq_1.c2 as TEXT)) as c3, 
    subq_1.c3 as c4
  from 
    (select  
          ref_2.c0 as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id2 as c2, 
          ref_7.student_id as c3, 
          case when (ref_3.student_id is NULL) 
              and ((ref_3.student_id >=
-- 861746410
 ref_3.student_id) 
                and (ref_7.student_id <=
-- 1918386023
 ref_3.student_id)) then ref_6.c0 else ref_6.c0 end
             as c4
        from 
          jennifer_0 as ref_2
                right join students as ref_3
                on (EXISTS (
                    select  
                        ref_3.student_id2 as c0, 
                        ref_2.c0 as c1
                      from 
                        students as ref_4
                      where ref_2.c0 is NULL))
              right join students as ref_5
              on ((ref_5.student_id <
-- 339335164
 ref_5.student_id) 
                  and (ref_5.student_id ==
-- 2063762111
 ref_3.student_id))
            inner join jennifer_0 as ref_6
              inner join students as ref_7
              on (((1=1)) 
                  and ((ref_7.student_id2 LIKE
-- 481387902
 ref_7.student_id) 
                    or (ref_7.student_id LIKE
-- 1602182790
 ref_7.student_id2)))
            on (ref_5.student_id !=
-- 159037710
 ref_7.student_id)
        where (select student_id from students)
             LIKE
-- 1805816260
 ref_5.student_id) as subq_1
  where subq_1.c4 is NULL
