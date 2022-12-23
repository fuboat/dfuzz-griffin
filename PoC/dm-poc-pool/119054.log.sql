WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c7 as c1, 
    subq_0.c5 as c2, 
    subq_0.c0 as c3, 
    cast(nullif(subq_0.c1,
      cast(null as DOUBLE)) as DOUBLE) as c4, 
    subq_0.c0 as c5, 
    subq_0.c3 as c6, 
    subq_0.c7 as c7, 
    subq_0.c0 as c8, 
    subq_0.c2 as c9, 
    subq_0.c7 as c10
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id2 as c1, 
                  37 as c2, 
                  ref_0.student_id as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id2 as c5
                from 
                  students as ref_1
                where (ref_1.student_id =
-- 303256490
 ref_1.student_id) 
                  or ((select student_id from students)
                       LIKE
-- 604209675
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          (select student_id2 from students)
             as c7
        from 
          students as ref_0
        where ((1<>1)) 
          and ((1<>1))) as subq_0
  where (subq_0.c2 MOD
-- 1016300961
 case when (((subq_0.c2 ==
-- 1504573876
 subq_0.c2) 
              and ((select student_id from students)
                   <
-- 1354205010
 subq_0.c1)) 
            and ((1=1))) 
          or (subq_0.c2 =
-- 303256490
 subq_0.c1) then subq_0.c1 else subq_0.c1 end
        ) 
    and ((select student_id from students)
         MOD
-- 1016300961
 subq_0.c1))
select  
    subq_1.c4 as c0
  from 
    (select  
            ref_3.student_id as c0, 
            ref_2.c2 as c1, 
            ref_2.c10 as c2, 
            ref_2.c10 as c3, 
            (select student_id2 from students)
               as c4, 
            ref_2.c8 as c5, 
            ref_3.student_id2 as c6, 
            ref_3.student_id as c7
          from 
            jennifer_0 as ref_2
              inner join students as ref_3
              on ((((1=1)) 
                    and (ref_3.student_id MOD
-- 1016300961
 ref_2.c0)) 
                  and (((1<>1)) 
                    and (ref_2.c5 is not NULL)))
          where ref_2.c10 LIKE
-- 1336720835
 cast(null as DOUBLE)) as subq_1
      right join (select  
            ref_4.c1 as c0
          from 
            jennifer_0 as ref_4
          where (1<>1)) as subq_2
      on ((subq_2.c0 is not NULL) 
          and (subq_1.c7 >
-- 1597070757
 subq_1.c0))
  where subq_1.c7 ==
-- 1504573876
 subq_1.c7
