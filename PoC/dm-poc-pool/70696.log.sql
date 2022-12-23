WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_0.student_id2 as c1, 
                    ref_0.student_id as c2, 
                    ref_1.student_id2 as c3, 
                    ref_0.student_id2 as c4, 
                    (select student_id from students)
                       as c5, 
                    ref_1.student_id2 as c6, 
                    ref_0.student_id as c7, 
                    ref_0.student_id as c8, 
                    ref_1.student_id as c9, 
                    ref_1.student_id as c10, 
                    ref_0.student_id2 as c11
                  from 
                    students as ref_1
                  where ref_1.student_id LIKE
-- 1407155919
 ref_1.student_id)) 
              and (ref_0.student_id2 LIKE
-- 949183050
 cast(null as TEXT)) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where (select student_id from students)
             MOD
-- 2095220412
 ref_0.student_id) as subq_0
  where case when (subq_0.c0 !=
-- 488204782
 subq_0.c0) 
        or ((select student_id from students)
             MOD
-- 2095220412
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
       !=
-- 488204782
 REGEXP_INSTR
-- 2132624027
(
      cast(subq_0.c0 as DOUBLE),
      cast(cast(null as TEXT) as TEXT))), 

jennifer_1 AS (select  
    subq_1.c2 as c0
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id as c5, 
          ref_2.student_id2 as c6, 
          ref_2.student_id as c7, 
          ref_2.student_id as c8, 
          ref_2.student_id as c9, 
          ref_2.student_id2 as c10, 
          ref_2.student_id2 as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id as c13, 
          ref_2.student_id as c14, 
          ref_2.student_id as c15, 
          (select student_id from students)
             as c16, 
          ref_2.student_id as c17
        from 
          students as ref_2
        where cast(null as TEXT) LIKE
-- 949183050
 ref_2.student_id2) as subq_1
  where cast(null as DOUBLE) <=
-- 1259378182
 case when ((subq_1.c14 <=
-- 1259378182
 subq_1.c7) 
          or (subq_1.c3 >
-- 1865427373
 subq_1.c3)) 
        and ((1=1)) then subq_1.c7 else subq_1.c7 end
      ), 

jennifer_2 AS (select  
    subq_2.c2 as c0
  from 
    (select  
          ref_3.student_id as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id2 as c3, 
          ref_3.student_id as c4
        from 
          students as ref_3
        where ref_3.student_id <=
-- 1259378182
 ref_3.student_id) as subq_2
  where (subq_2.c3 LIKE
-- 949183050
 subq_2.c3) 
    or ((1=1)))
select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2, 
    case when subq_3.c0 >=
-- 2056184710
 (select student_id from students)
           then subq_3.c0 else subq_3.c0 end
       as c3
  from 
    (select  
          ref_7.student_id as c0
        from 
          jennifer_0 as ref_4
                  right join students as ref_5
                  on (((ref_5.student_id !=
-- 488204782
 ref_5.student_id) 
                        or ((select student_id from students)
                             <
-- 1727760536
 ref_5.student_id)) 
                      and (ref_4.c0 is not NULL))
                inner join jennifer_2 as ref_6
                  right join students as ref_7
                  on (ref_6.c0 !=
-- 488204782
 ref_6.c0)
                on (((1<>1)) 
                    and (ref_5.student_id <
-- 1727760536
 (select student_id from students)
                        ))
              inner join jennifer_0 as ref_8
              on (ref_5.student_id >
-- 1865427373
 ref_8.c0)
            right join students as ref_9
            on (((ref_5.student_id is NULL) 
                  or ((ref_5.student_id2 is NULL) 
                    and ((select student_id from students)
                         <=
-- 1259378182
 (select student_id from students)
                        ))) 
                or (ref_4.c0 ==
-- 1600999159
 ref_8.c0))
        where REGEXP_REPLACE
-- 102111096
(
            cast(ref_6.c0 as DOUBLE),
            cast(ref_7.student_id as DOUBLE)) MOD
-- 2095220412
 ref_6.c0) as subq_3
  where EXISTS (
    select  
        ref_11.student_id as c0
      from 
        jennifer_1 as ref_10
          right join students as ref_11
          on ((select student_id from students)
                 ==
-- 1600999159
 subq_3.c0)
      where (1<>1))
