WITH 
jennifer_0 AS (select  
    cast(coalesce(subq_0.c5,
      subq_0.c1) as TEXT) as c0, 
    subq_0.c6 as c1, 
    subq_0.c3 as c2, 
    subq_0.c4 as c3
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_3.student_id2 as c1, 
                  ref_3.student_id2 as c2, 
                  ref_3.student_id2 as c3
                from 
                  students as ref_4
                where ref_1.student_id LIKE
-- 890060908
 ref_3.student_id2) then ref_1.student_id else ref_1.student_id end
             as c3, 
          ref_3.student_id2 as c4, 
          ref_2.student_id2 as c5, 
          ref_3.student_id as c6
        from 
          students as ref_0
            inner join students as ref_1
              right join students as ref_2
                right join students as ref_3
                on ((ref_2.student_id !=
-- 693866392
 ref_2.student_id) 
                    or (ref_2.student_id >
-- 228698447
 ref_2.student_id))
              on (ref_2.student_id2 is not NULL)
            on (ref_0.student_id2 is NULL)
        where (select student_id from students)
             =
-- 188043983
 ref_2.student_id) as subq_0
  where (((1=1)) 
      and (EXISTS (
        select  
            (select student_id from students)
               as c0, 
            ref_5.student_id2 as c1, 
            ref_5.student_id2 as c2, 
            ref_5.student_id as c3, 
            subq_0.c1 as c4, 
            subq_0.c6 as c5, 
            ref_5.student_id as c6, 
            subq_0.c0 as c7, 
            subq_0.c6 as c8
          from 
            students as ref_5
          where (select student_id from students)
               <>
-- 159897004
 subq_0.c6))) 
    or ((select student_id from students)
         <
-- 243444543
 case when ((subq_0.c6 ==
-- 2014126950
 subq_0.c6) 
            or ((subq_0.c3 !=
-- 693866392
 subq_0.c3) 
              and (subq_0.c3 ==
-- 2014126950
 subq_0.c3))) 
          and (subq_0.c3 ==
-- 2014126950
 subq_0.c6) then subq_0.c3 else subq_0.c3 end
        )), 

jennifer_1 AS (select  
    ref_6.student_id as c0
  from 
    students as ref_6
  where ref_6.student_id2 LIKE
-- 1769615304
 ref_6.student_id2)
select  
    subq_1.c6 as c0, 
    ref_14.student_id as c1, 
    33 as c2, 
    ref_7.student_id2 as c3, 
    61 as c4, 
    ref_9.student_id2 as c5, 
    ref_14.student_id as c6, 
    subq_2.c3 as c7, 
    (select student_id from students)
       as c8, 
    subq_2.c1 as c9, 
    ref_7.student_id2 as c10, 
    cast(coalesce(ref_9.student_id,
      subq_1.c9) as DOUBLE) as c11, 
    ref_13.c0 as c12
  from 
    students as ref_7
          inner join students as ref_8
            inner join students as ref_9
            on (ref_8.student_id = ref_9.student_id )
          on (((ref_7.student_id =
-- 188043983
 ref_7.student_id) 
                and ((select student_id from students)
                     <
-- 243444543
 ref_9.student_id)) 
              or ((1=1)))
        inner join (select  
              ref_10.student_id as c0, 
              ref_10.student_id as c1, 
              ref_10.student_id2 as c2, 
              ref_10.student_id2 as c3, 
              ref_10.student_id2 as c4, 
              88 as c5, 
              ref_10.student_id2 as c6, 
              ref_10.student_id2 as c7, 
              ref_10.student_id2 as c8, 
              ref_10.student_id as c9, 
              ref_10.student_id2 as c10, 
              ref_10.student_id2 as c11, 
              ref_10.student_id as c12, 
              ref_10.student_id as c13
            from 
              students as ref_10
            where EXISTS (
              select  
                  ref_11.student_id as c0, 
                  ref_10.student_id as c1, 
                  ref_11.student_id as c2, 
                  ref_11.student_id2 as c3, 
                  ref_10.student_id as c4, 
                  ref_10.student_id2 as c5, 
                  ref_10.student_id as c6, 
                  ref_11.student_id2 as c7, 
                  28 as c8, 
                  20 as c9, 
                  ref_11.student_id2 as c10, 
                  ref_10.student_id2 as c11, 
                  (select student_id from students)
                     as c12
                from 
                  students as ref_11
                where ref_10.student_id2 LIKE
-- 1189256387
 ref_10.student_id)) as subq_1
        on (subq_1.c1 >=
-- 879683501
 cast(null as DOUBLE))
      inner join (select  
              ref_12.c0 as c0, 
              ref_12.c0 as c1, 
              ref_12.c0 as c2, 
              ref_12.c0 as c3
            from 
              jennifer_1 as ref_12
            where ref_12.c0 ==
-- 2014126950
 ref_12.c0) as subq_2
        inner join jennifer_0 as ref_13
          left join students as ref_14
            inner join jennifer_1 as ref_15
            on ((1<>1))
          on (ref_13.c2 = ref_14.student_id )
        on ((1=1))
      on (((subq_1.c6 LIKE
-- 1189256387
 (select student_id from students)
                ) 
            and (ref_13.c2 is NULL)) 
          or (subq_1.c0 !=
-- 693866392
 ref_9.student_id))
  where cast(coalesce(subq_1.c8,
      ref_9.student_id2) as TEXT) LIKE
-- 1189256387
 subq_2.c0
