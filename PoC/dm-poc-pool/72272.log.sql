WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    38 as c1, 
    subq_0.c3 as c2, 
    subq_0.c2 as c3, 
    subq_0.c2 as c4
  from 
    (select  
          ref_0.student_id2 as c0, 
          (select student_id2 from students)
             as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id as c4, 
                  ref_1.student_id as c5, 
                  ref_1.student_id2 as c6
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 890060908
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5
        from 
          students as ref_0
        where ref_0.student_id MOD
-- 355126162
 ref_0.student_id) as subq_0
  where cast(nullif(subq_0.c2,
      subq_0.c3) as DOUBLE) >
-- 228698447
 subq_0.c3)
select  
    ref_3.student_id as c0
  from 
    jennifer_0 as ref_2
                right join students as ref_3
                on ((ref_2.c2 MOD
-- 355126162
 (select student_id from students)
                        ) 
                    or (ref_2.c3 <
-- 243444543
 ref_2.c3))
              left join jennifer_0 as ref_4
              on (ref_2.c2 <
-- 243444543
 ref_3.student_id)
            inner join students as ref_5
            on (ref_2.c3 = ref_5.student_id )
          inner join students as ref_6
          on ((1<>1))
        inner join students as ref_7
        on (ref_2.c2 = ref_7.student_id )
      inner join (select  
            ref_8.student_id2 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_8.student_id as c2, 
            ref_8.student_id as c3, 
            ref_8.student_id as c4, 
            ref_8.student_id as c5, 
            ref_8.student_id2 as c6, 
            ref_8.student_id2 as c7, 
            ref_8.student_id as c8, 
            ref_8.student_id2 as c9, 
            ref_8.student_id2 as c10, 
            ref_8.student_id2 as c11, 
            ref_8.student_id as c12, 
            ref_8.student_id as c13, 
            ref_8.student_id2 as c14, 
            88 as c15, 
            ref_8.student_id2 as c16, 
            ref_8.student_id2 as c17, 
            ref_8.student_id2 as c18, 
            ref_8.student_id as c19, 
            ref_8.student_id as c20
          from 
            students as ref_8
          where ref_8.student_id is NULL) as subq_1
      on (ref_3.student_id <
-- 243444543
 subq_1.c5)
  where subq_1.c13 =
-- 188043983
 ref_5.student_id
