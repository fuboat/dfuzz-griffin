WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id2 as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id2 as c3, 
                  ref_1.student_id2 as c4, 
                  ref_0.student_id2 as c5, 
                  ref_1.student_id2 as c6, 
                  ref_0.student_id2 as c7, 
                  ref_1.student_id2 as c8, 
                  ref_0.student_id2 as c9
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1827946632
 cast(null as DOUBLE)) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          (select student_id2 from students)
             as c5, 
          78 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          1 as c10
        from 
          students as ref_0
        where ref_0.student_id ==
-- 158535326
 cast(null as DOUBLE)) as subq_0
  where (subq_0.c0 <>
-- 1026201114
 subq_0.c1) 
    and (subq_0.c0 is not NULL)), 

jennifer_1 AS (select  
    ref_2.student_id as c0
  from 
    students as ref_2
  where ref_2.student_id !=
-- 757950880
 ref_2.student_id)
select  
    (select student_id2 from students)
       as c0, 
    case when (subq_1.c3 <=
-- 2087770711
 ref_3.c0) 
        or ((((1=1)) 
            and ((ref_3.c0 ==
-- 158535326
 subq_1.c3) 
              and ((subq_1.c3 ==
-- 158535326
 ref_3.c0) 
                and (ref_3.c0 ==
-- 158535326
 subq_1.c3)))) 
          or (EXISTS (
            select  
                subq_1.c0 as c0, 
                ref_5.student_id as c1, 
                ref_3.c0 as c2, 
                subq_1.c1 as c3, 
                subq_1.c3 as c4, 
                ref_3.c0 as c5, 
                ref_5.student_id as c6, 
                ref_5.student_id as c7, 
                ref_3.c0 as c8, 
                ref_5.student_id2 as c9, 
                ref_5.student_id2 as c10, 
                ref_3.c0 as c11, 
                ref_3.c0 as c12, 
                subq_1.c2 as c13, 
                subq_1.c3 as c14, 
                ref_3.c0 as c15, 
                subq_1.c0 as c16, 
                ref_5.student_id as c17, 
                ref_5.student_id2 as c18, 
                ref_5.student_id2 as c19, 
                ref_5.student_id2 as c20, 
                subq_1.c3 as c21, 
                subq_1.c2 as c22, 
                ref_5.student_id2 as c23, 
                subq_1.c1 as c24, 
                16 as c25
              from 
                students as ref_5
              where ref_3.c0 !=
-- 757950880
 ref_3.c0))) then ref_3.c0 else ref_3.c0 end
       as c1, 
    subq_1.c3 as c2
  from 
    jennifer_0 as ref_3
      inner join (select  
            ref_4.c0 as c0, 
            ref_4.c0 as c1, 
            ref_4.c0 as c2, 
            ref_4.c0 as c3
          from 
            jennifer_0 as ref_4
          where ref_4.c0 >=
-- 1991241042
 ref_4.c0) as subq_1
      on (ref_3.c0 = subq_1.c0 )
  where subq_1.c0 ==
-- 158535326
 subq_1.c0
