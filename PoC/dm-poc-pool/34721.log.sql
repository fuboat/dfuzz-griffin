WITH 
jennifer_0 AS (select  
    ref_1.student_id as c0, 
    ref_2.student_id as c1, 
    ref_1.student_id2 as c2, 
    ref_0.student_id as c3, 
    ref_6.student_id as c4
  from 
    students as ref_0
          inner join students as ref_1
            left join students as ref_2
            on (ref_1.student_id = ref_2.student_id )
          on ((ref_0.student_id <=
-- 654443493
 ref_0.student_id) 
              or (ref_2.student_id =
-- 777766506
 cast(null as DOUBLE)))
        right join students as ref_3
        on (EXISTS (
            select  
                ref_4.student_id as c0
              from 
                students as ref_4
                  left join students as ref_5
                  on (ref_1.student_id LIKE
-- 1119263682
 cast(null as TEXT))
              where ref_1.student_id <
-- 248020139
 ref_5.student_id))
      left join students as ref_6
      on (ref_0.student_id is NULL)
  where ref_0.student_id !=
-- 1939880258
 ref_0.student_id)
select  
    subq_0.c26 as c0, 
    subq_0.c15 as c1
  from 
    (select  
          ref_7.c2 as c0, 
          ref_7.c0 as c1, 
          ref_7.c0 as c2, 
          ref_7.c4 as c3, 
          ref_7.c2 as c4, 
          ref_7.c2 as c5, 
          ref_7.c4 as c6, 
          ref_7.c1 as c7, 
          ref_7.c2 as c8, 
          ref_7.c2 as c9, 
          ref_7.c4 as c10, 
          ref_7.c2 as c11, 
          ref_7.c4 as c12, 
          ref_7.c0 as c13, 
          ref_7.c2 as c14, 
          ref_7.c1 as c15, 
          ref_7.c4 as c16, 
          ref_7.c2 as c17, 
          ref_7.c3 as c18, 
          ref_7.c2 as c19, 
          ref_7.c3 as c20, 
          ref_7.c2 as c21, 
          ref_7.c4 as c22, 
          ref_7.c4 as c23, 
          ref_7.c1 as c24, 
          ref_7.c0 as c25, 
          ref_7.c4 as c26, 
          (select student_id from students)
             as c27, 
          ref_7.c0 as c28, 
          ref_7.c3 as c29, 
          ref_7.c4 as c30
        from 
          jennifer_0 as ref_7
        where (((select student_id2 from students)
                 is not NULL) 
            or ((select student_id2 from students)
                 is NULL)) 
          or ((ref_7.c4 is not NULL) 
            and (ref_7.c2 LIKE
-- 2002665000
 ref_7.c2))) as subq_0
  where EXISTS (
    select  
        ref_12.c2 as c0, 
        subq_1.c0 as c1, 
        subq_0.c18 as c2, 
        subq_0.c14 as c3, 
        ref_10.c3 as c4, 
        subq_1.c0 as c5, 
        (select student_id from students)
           as c6, 
        ref_9.student_id as c7, 
        ref_12.c2 as c8, 
        ref_13.c3 as c9, 
        ref_9.student_id as c10, 
        ref_9.student_id as c11
      from 
        (select  
                ref_8.student_id2 as c0
              from 
                students as ref_8
              where subq_0.c19 LIKE
-- 739208291
 subq_0.c3) as subq_1
          inner join students as ref_9
            left join jennifer_0 as ref_10
                  right join students as ref_11
                  on ((1<>1))
                inner join jennifer_0 as ref_12
                on (ref_12.c0 is not NULL)
              inner join jennifer_0 as ref_13
              on ((1=1))
            on (ref_11.student_id2 is not NULL)
          on (subq_0.c10 >
-- 1518654001
 subq_0.c3)
      where subq_0.c1 >=
-- 889728184
 ref_12.c4)
