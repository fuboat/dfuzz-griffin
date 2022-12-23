WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    46 as c3, 
    subq_0.c1 as c4, 
    71 as c5
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where (ref_0.student_id MOD
-- 1787189168
 ref_0.student_id) 
          or (ref_0.student_id <
-- 1974571475
 ref_0.student_id)) as subq_0
  where subq_0.c3 MOD
-- 1787189168
 subq_0.c1), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2, 
    subq_1.c0 as c3, 
    cast(nullif((select student_id from students)
        ,
      subq_1.c1) as DOUBLE) as c4, 
    ROUND
-- 216272000
(
      cast(subq_1.c1 as DOUBLE)) as c5, 
    (select student_id from students)
       as c6, 
    subq_1.c1 as c7
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1
        from 
          students as ref_1
        where ((select student_id from students)
               !=
-- 1781485213
 ref_1.student_id) 
          and (ref_1.student_id >=
-- 1010014811
 ref_1.student_id)) as subq_1
  where subq_1.c1 is not NULL), 

jennifer_2 AS (select  
    subq_2.c4 as c0, 
    subq_2.c0 as c1, 
    case when (subq_2.c10 >=
-- 1010014811
 subq_2.c2) 
        and (((subq_2.c8 <=
-- 1501830323
 subq_2.c6) 
            or ((subq_2.c3 <
-- 1974571475
 subq_2.c11) 
              or (EXISTS (
                select  
                    subq_2.c4 as c0, 
                    ref_4.student_id as c1, 
                    subq_2.c11 as c2, 
                    ref_4.student_id as c3, 
                    ref_4.student_id as c4, 
                    subq_2.c8 as c5, 
                    subq_2.c8 as c6, 
                    subq_2.c8 as c7, 
                    subq_2.c0 as c8, 
                    ref_4.student_id as c9, 
                    subq_2.c2 as c10, 
                    subq_2.c6 as c11, 
                    ref_4.student_id as c12, 
                    ref_4.student_id as c13, 
                    subq_2.c8 as c14, 
                    subq_2.c9 as c15, 
                    ref_4.student_id as c16, 
                    subq_2.c0 as c17, 
                    ref_4.student_id as c18, 
                    subq_2.c2 as c19, 
                    100 as c20, 
                    subq_2.c8 as c21, 
                    subq_2.c10 as c22, 
                    subq_2.c6 as c23, 
                    subq_2.c7 as c24, 
                    subq_2.c9 as c25
                  from 
                    students as ref_4
                  where (subq_2.c6 is not NULL) 
                    and (EXISTS (
                      select  
                          ref_5.student_id as c0, 
                          ref_5.student_id as c1, 
                          2 as c2, 
                          ref_5.student_id as c3, 
                          ref_4.student_id as c4, 
                          ref_5.student_id as c5
                        from 
                          students as ref_5
                        where (1<>1))))))) 
          and (subq_2.c11 <>
-- 409098738
 subq_2.c8)) then subq_2.c0 else subq_2.c0 end
       as c2, 
    subq_2.c5 as c3, 
    subq_2.c4 as c4, 
    subq_2.c0 as c5, 
    subq_2.c11 as c6, 
    subq_2.c9 as c7, 
    subq_2.c3 as c8, 
    subq_2.c10 as c9, 
    subq_2.c7 as c10
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id as c5, 
          ref_2.student_id as c6, 
          ref_2.student_id as c7, 
          ref_2.student_id as c8, 
          case when (ref_2.student_id is NULL) 
              and (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_3.student_id as c1, 
                    ref_2.student_id as c2, 
                    48 as c3, 
                    ref_3.student_id as c4, 
                    ref_2.student_id as c5, 
                    ref_2.student_id as c6, 
                    ref_3.student_id as c7, 
                    ref_2.student_id as c8, 
                    ref_3.student_id as c9, 
                    ref_2.student_id as c10, 
                    ref_2.student_id as c11, 
                    ref_3.student_id as c12, 
                    ref_2.student_id as c13
                  from 
                    students as ref_3
                  where (select student_id from students)
                       LIKE
-- 616716465
 ref_2.student_id)) then ref_2.student_id else ref_2.student_id end
             as c9, 
          ref_2.student_id as c10, 
          ref_2.student_id as c11
        from 
          students as ref_2
        where (ref_2.student_id <=
-- 1501830323
 ref_2.student_id) 
          and ((1<>1))) as subq_2
  where subq_2.c7 <
-- 1974571475
 case when (subq_2.c3 <=
-- 1501830323
 subq_2.c9) 
        or (subq_2.c1 <>
-- 409098738
 case when (1=1) then subq_2.c10 else subq_2.c10 end
            ) then subq_2.c9 else subq_2.c9 end
      )
select  
    subq_3.c0 as c0, 
    subq_3.c3 as c1, 
    subq_3.c2 as c2
  from 
    (select  
          ref_7.c10 as c0, 
          ref_7.c5 as c1, 
          ref_6.c9 as c2, 
          ref_7.c4 as c3
        from 
          jennifer_2 as ref_6
            right join jennifer_2 as ref_7
            on ((ref_6.c1 is NULL) 
                and (ref_6.c9 MOD
-- 1787189168
 ref_6.c6))
        where ref_6.c7 is NULL) as subq_3
  where subq_3.c3 <>
-- 409098738
 subq_3.c2
