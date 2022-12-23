WITH 
jennifer_0 AS (select  
    subq_0.c10 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c11 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          (select student_id from students)
             as c0, 
          ref_0.student_id2 as c1, 
          cast(coalesce(ref_0.student_id,
            ref_0.student_id) as DOUBLE) as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id as c4, 
                  ref_1.student_id2 as c5, 
                  ref_0.student_id as c6, 
                  ref_0.student_id2 as c7, 
                  ref_0.student_id2 as c8, 
                  ref_1.student_id as c9, 
                  ref_1.student_id as c10, 
                  ref_1.student_id as c11, 
                  ref_0.student_id as c12, 
                  ref_0.student_id as c13, 
                  ref_1.student_id2 as c14, 
                  ref_1.student_id2 as c15, 
                  (select student_id2 from students)
                     as c16, 
                  ref_1.student_id as c17, 
                  ref_1.student_id as c18, 
                  ref_0.student_id2 as c19, 
                  ref_0.student_id as c20, 
                  ref_0.student_id as c21, 
                  ref_0.student_id2 as c22
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 1684041504
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id2 as c11
        from 
          students as ref_0
        where (select student_id from students)
             <
-- 218354288
 ref_0.student_id) as subq_0
  where subq_0.c4 >=
-- 926773732
 case when ((1<>1)) 
        or (subq_0.c0 >=
-- 926773732
 subq_0.c6) then subq_0.c6 else subq_0.c6 end
      )
select  
    ref_6.student_id2 as c0, 
    ref_4.c4 as c1
  from 
    students as ref_2
        inner join (select  
                ref_3.c3 as c0, 
                ref_3.c2 as c1
              from 
                jennifer_0 as ref_3
              where ((ref_3.c2 LIKE
-- 1662136340
 ref_3.c1) 
                  or ((1<>1))) 
                or ((select student_id from students)
                     >
-- 591020956
 ref_3.c4)) as subq_1
          inner join jennifer_0 as ref_4
              left join students as ref_5
              on (ref_4.c1 !=
-- 1122213825
 (select student_id from students)
                    )
            right join students as ref_6
            on (ref_5.student_id <
-- 218354288
 ref_4.c2)
          on ((1<>1))
        on (ref_6.student_id !=
-- 1122213825
 ref_5.student_id)
      left join students as ref_7
        inner join students as ref_8
        on (ref_8.student_id is NULL)
      on ((1<>1))
  where ref_8.student_id2 is not NULL
