WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_1.c3 as c1, 
    subq_0.c2 as c2, 
    DIFFERENCE
-- 792378194
(
      cast(subq_0.c2 as INT),
      cast(subq_1.c1 as INT)) as c3, 
    subq_0.c2 as c4, 
    (select student_id2 from students)
       as c5, 
    subq_0.c2 as c6
  from 
    (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id2 as c2
          from 
            students as ref_0
              left join students as ref_1
              on (ref_0.student_id2 = ref_1.student_id2 )
          where ref_0.student_id2 =
-- 114204634
 ref_1.student_id2) as subq_0
      inner join (select  
            ref_2.student_id2 as c0, 
            ref_2.student_id2 as c1, 
            56 as c2, 
            ref_2.student_id2 as c3, 
            ref_2.student_id as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id2 as c6, 
            ref_2.student_id2 as c7
          from 
            students as ref_2
          where ((1=1)) 
            or ((1<>1))) as subq_1
      on ((subq_0.c2 is not NULL) 
          or (subq_1.c0 =
-- 114204634
 subq_0.c1))
  where (1=1)), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_5.student_id2 as c0
        from 
          students as ref_3
              right join students as ref_4
              on (ref_3.student_id2 LIKE
-- 992670086
 16)
            inner join students as ref_5
            on (ref_4.student_id2 !=
-- 1166995992
 ref_3.student_id2)
        where ref_3.student_id is NULL) as subq_2
  where (subq_2.c0 <
-- 805034979
 subq_2.c0) 
    or ((subq_2.c0 is NULL) 
      or (subq_2.c0 LIKE
-- 992670086
 subq_2.c0))), 

jennifer_2 AS (select  
    subq_3.c4 as c0
  from 
    (select  
          ref_6.student_id as c0, 
          case when ref_6.student_id2 =
-- 114204634
 ref_6.student_id2 then ref_6.student_id else ref_6.student_id end
             as c1, 
          case when EXISTS (
              select  
                  ref_7.student_id2 as c0, 
                  ref_6.student_id as c1, 
                  ref_6.student_id as c2
                from 
                  students as ref_7
                where ref_7.student_id2 LIKE
-- 992670086
 ref_7.student_id2) then ref_6.student_id else ref_6.student_id end
             as c2, 
          ref_6.student_id2 as c3, 
          ref_6.student_id as c4, 
          26 as c5, 
          ref_6.student_id2 as c6
        from 
          students as ref_6
        where ref_6.student_id2 ==
-- 749038829
 (select student_id2 from students)
            ) as subq_3
  where ((EXISTS (
        select  
            subq_3.c1 as c0, 
            ref_8.student_id2 as c1, 
            ref_8.student_id2 as c2, 
            subq_3.c6 as c3, 
            subq_3.c2 as c4
          from 
            students as ref_8
          where subq_3.c3 >
-- 1715606032
 ref_8.student_id2)) 
      and ((select student_id2 from students)
           <>
-- 163559090
 (select student_id2 from students)
          )) 
    or (subq_3.c3 is not NULL))
select  
    ref_11.c0 as c0, 
    ref_11.c0 as c1, 
    ref_11.c0 as c2, 
    ref_11.c0 as c3, 
    REGEXP_REPLACE
-- 603313082
(
      cast(subq_4.c2 as INT),
      cast(subq_4.c2 as INT)) as c4, 
    ref_11.c0 as c5
  from 
    (select  
            ref_9.student_id2 as c0, 
            ref_10.c0 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_9.student_id as c3, 
            ref_9.student_id as c4
          from 
            students as ref_9
              inner join jennifer_2 as ref_10
              on (78 >
-- 1715606032
 (select student_id2 from students)
                    )
          where ref_9.student_id is NULL) as subq_4
      inner join jennifer_2 as ref_11
      on (((subq_4.c0 ==
-- 749038829
 subq_4.c0) 
            and (subq_4.c2 >=
-- 1559737840
 (select student_id2 from students)
                )) 
          or ((1<>1)))
  where subq_4.c1 is not NULL
