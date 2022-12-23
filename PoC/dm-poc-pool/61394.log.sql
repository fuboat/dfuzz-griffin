WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c2 as c1, 
    subq_0.c1 as c2, 
    subq_0.c0 as c3, 
    subq_0.c2 as c4, 
    subq_0.c2 as c5, 
    subq_0.c0 as c6, 
    POWER
-- 1371374322
(
      cast(subq_0.c2 as DOUBLE),
      cast(subq_0.c2 as DOUBLE)) as c7, 
    subq_0.c1 as c8, 
    subq_0.c0 as c9, 
    subq_0.c2 as c10, 
    subq_0.c2 as c11, 
    (select student_id2 from students)
       as c12
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_2.student_id as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_2.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  ref_2.student_id2 as c3, 
                  ref_2.student_id as c4, 
                  (select student_id from students)
                     as c5, 
                  ref_2.student_id2 as c6
                from 
                  students as ref_3
                where ref_3.student_id LIKE
-- 1156832768
 (select student_id2 from students)
                    ) then ref_2.student_id else ref_2.student_id end
             as c2
        from 
          students as ref_0
              left join students as ref_1
              on ((ref_0.student_id2 LIKE
-- 1232820303
 ref_0.student_id2) 
                  and ((1=1)))
            inner join students as ref_2
            on (ref_2.student_id ==
-- 1674254335
 ref_0.student_id)
        where EXISTS (
          select  
              ref_1.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              (select student_id from students)
                 as c3, 
              ref_1.student_id2 as c4, 
              ref_0.student_id as c5, 
              ref_1.student_id as c6, 
              ref_4.student_id2 as c7
            from 
              students as ref_4
            where ref_0.student_id2 is not NULL)) as subq_0
  where subq_0.c1 ==
-- 1674254335
 case when case when (subq_0.c2 <>
-- 1343581385
 subq_0.c2) 
            and (subq_0.c2 =
-- 578758281
 subq_0.c1) then subq_0.c2 else subq_0.c2 end
           <>
-- 1343581385
 subq_0.c2 then subq_0.c1 else subq_0.c1 end
      ), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9, 
    (select student_id from students)
       as c10, 
    subq_1.c0 as c11, 
    subq_1.c0 as c12, 
    subq_1.c0 as c13, 
    subq_1.c0 as c14, 
    subq_1.c0 as c15, 
    subq_1.c0 as c16, 
    subq_1.c0 as c17, 
    subq_1.c0 as c18, 
    subq_1.c0 as c19
  from 
    (select  
          ref_5.student_id as c0
        from 
          students as ref_5
        where ref_5.student_id <>
-- 1343581385
 cast(null as DOUBLE)) as subq_1
  where subq_1.c0 <
-- 1672743833
 subq_1.c0), 

jennifer_2 AS (select  
    subq_3.c2 as c0, 
    subq_3.c2 as c1, 
    subq_3.c6 as c2, 
    subq_2.c1 as c3, 
    ref_8.student_id2 as c4
  from 
    (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id2 as c1
          from 
            students as ref_6
          where ref_6.student_id !=
-- 1062226038
 ref_6.student_id) as subq_2
      right join (select  
              ref_7.student_id2 as c0, 
              ref_7.student_id2 as c1, 
              (select student_id from students)
                 as c2, 
              ref_7.student_id as c3, 
              ref_7.student_id2 as c4, 
              ref_7.student_id as c5, 
              ref_7.student_id as c6, 
              ref_7.student_id2 as c7
            from 
              students as ref_7
            where ref_7.student_id <>
-- 1343581385
 ref_7.student_id) as subq_3
        inner join students as ref_8
        on (subq_3.c6 >=
-- 1153832431
 ref_8.student_id)
      on ((1=1))
  where ref_8.student_id LIKE
-- 1156832768
 subq_3.c1)
select  
    ref_12.c3 as c0, 
    ref_9.c8 as c1, 
    (select student_id from students)
       as c2, 
    ref_12.c4 as c3, 
    18 as c4, 
    (select student_id from students)
       as c5, 
    ref_12.c2 as c6, 
    ref_11.student_id2 as c7, 
    subq_4.c0 as c8, 
    ref_12.c3 as c9
  from 
    jennifer_1 as ref_9
        left join jennifer_0 as ref_10
          right join students as ref_11
            left join jennifer_2 as ref_12
            on (ref_12.c0 >
-- 383919430
 ref_12.c0)
          on (ref_10.c11 =
-- 578758281
 ref_10.c5)
        on ((ref_10.c6 LIKE
-- 1232820303
 ref_12.c3) 
            or ((1<>1)))
      left join (select  
            21 as c0
          from 
            jennifer_0 as ref_13
          where EXISTS (
            select  
                ref_13.c4 as c0, 
                ref_14.c0 as c1
              from 
                jennifer_0 as ref_14
              where ref_13.c1 >=
-- 1153832431
 ref_13.c10)) as subq_4
      on (ref_10.c11 >
-- 383919430
 ref_10.c1)
  where ref_10.c5 LIKE
-- 62455309
 ref_9.c14
