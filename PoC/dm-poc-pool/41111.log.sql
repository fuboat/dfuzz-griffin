WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when (ref_0.student_id >
-- 1568713979
 ref_0.student_id) 
              or (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_0.student_id2 as c1, 
                    ref_0.student_id as c2, 
                    ref_1.student_id2 as c3, 
                    ref_0.student_id2 as c4, 
                    ref_0.student_id as c5, 
                    ref_0.student_id2 as c6
                  from 
                    students as ref_1
                  where ref_0.student_id2 LIKE
-- 629116052
 ref_0.student_id2)) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id <>
-- 1129643180
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        ref_5.student_id2 as c0, 
        cast(nullif(ref_5.student_id,
          cast(null as DOUBLE)) as DOUBLE) as c1, 
        cast(nullif(subq_0.c0,
          subq_0.c0) as DOUBLE) as c2, 
        ref_3.student_id2 as c3, 
        ref_3.student_id2 as c4, 
        subq_0.c0 as c5, 
        90 as c6, 
        subq_0.c0 as c7, 
        ref_3.student_id as c8, 
        subq_0.c0 as c9, 
        ref_3.student_id2 as c10, 
        ref_2.student_id2 as c11, 
        ref_2.student_id2 as c12, 
        case when ref_5.student_id LIKE
-- 950361526
 ref_5.student_id2 then subq_0.c0 else subq_0.c0 end
           as c13, 
        ref_5.student_id as c14, 
        subq_0.c0 as c15, 
        ref_5.student_id2 as c16, 
        ref_3.student_id as c17, 
        subq_0.c0 as c18
      from 
        students as ref_2
              inner join students as ref_3
              on (ref_3.student_id =
-- 1211687684
 ref_2.student_id)
            left join students as ref_4
            on (ref_4.student_id >
-- 1568713979
 subq_0.c0)
          inner join students as ref_5
          on ((subq_0.c0 is not NULL) 
              or (ref_4.student_id ==
-- 589494289
 ref_5.student_id))
      where ref_3.student_id <>
-- 1129643180
 ref_5.student_id))
select  
    ref_7.student_id2 as c0, 
    ref_6.student_id as c1, 
    ref_6.student_id as c2, 
    ref_6.student_id2 as c3, 
    ref_6.student_id as c4
  from 
    students as ref_6
      left join students as ref_7
      on (cast(coalesce(ref_7.student_id2,
            ref_6.student_id2) as TEXT) LIKE
-- 629116052
 ref_6.student_id2)
  where EXISTS (
    select  
        ref_6.student_id as c0
      from 
        students as ref_8
            left join jennifer_0 as ref_9
            on (ref_8.student_id = ref_9.c0 )
          inner join jennifer_0 as ref_10
          on (ref_8.student_id = ref_10.c0 )
      where ref_6.student_id <
-- 802333329
 ref_10.c0)
