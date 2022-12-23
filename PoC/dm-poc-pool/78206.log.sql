WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    subq_0.c2 as c1, 
    subq_0.c2 as c2, 
    (select student_id from students)
       as c3, 
    (select student_id2 from students)
       as c4, 
    subq_0.c3 as c5, 
    cast(nullif(subq_0.c3,
      subq_0.c1) as DOUBLE) as c6
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id2 as c4, 
                  ref_1.student_id2 as c5, 
                  ref_1.student_id2 as c6, 
                  ref_1.student_id as c7, 
                  ref_0.student_id2 as c8, 
                  ref_1.student_id as c9, 
                  ref_1.student_id2 as c10, 
                  ref_0.student_id2 as c11, 
                  ref_0.student_id2 as c12, 
                  ref_0.student_id as c13, 
                  ref_0.student_id as c14, 
                  ref_0.student_id2 as c15, 
                  ref_0.student_id as c16, 
                  ref_1.student_id2 as c17, 
                  ref_1.student_id2 as c18, 
                  ref_1.student_id as c19, 
                  ref_1.student_id as c20, 
                  ref_1.student_id2 as c21, 
                  ref_0.student_id2 as c22, 
                  ref_1.student_id2 as c23, 
                  (select student_id from students)
                     as c24, 
                  ref_1.student_id as c25, 
                  ref_0.student_id2 as c26
                from 
                  students as ref_1
                where ((EXISTS (
                      select  
                          ref_0.student_id as c0
                        from 
                          students as ref_2
                        where (ref_2.student_id !=
-- 1288761018
 ref_1.student_id) 
                          or (((select student_id from students)
                                 <
-- 933489709
 ref_0.student_id) 
                            or (((cast(null as DOUBLE) >=
-- 1789547096
 ref_0.student_id) 
                                and (ref_1.student_id2 LIKE
-- 1393090759
 ref_1.student_id)) 
                              and (ref_1.student_id !=
-- 1288761018
 ref_1.student_id))))) 
                    or ((1<>1))) 
                  or (ref_1.student_id =
-- 577993740
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where ref_0.student_id =
-- 577993740
 ref_0.student_id) as subq_0
  where cast(coalesce(case when subq_0.c2 <
-- 933489709
 case when ((subq_0.c1 <>
-- 405602463
 subq_0.c1) 
                and (subq_0.c3 =
-- 577993740
 subq_0.c1)) 
              or (EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    (select student_id2 from students)
                       as c1, 
                    subq_0.c3 as c2, 
                    ref_3.student_id as c3, 
                    subq_0.c1 as c4
                  from 
                    students as ref_3
                  where (cast(null as DOUBLE) >
-- 1045606619
 ref_3.student_id) 
                    or (subq_0.c2 ==
-- 397533389
 subq_0.c1))) then subq_0.c3 else subq_0.c3 end
             then subq_0.c3 else subq_0.c3 end
        ,
      subq_0.c2) as DOUBLE) MOD
-- 1438357886
 (select student_id from students)
      )
select  
    ref_4.c5 as c0, 
    ref_6.student_id as c1, 
    ref_4.c3 as c2, 
    IDENT_INCR
-- 884202611
(
      cast(ref_4.c4 as TEXT)) as c3
  from 
    jennifer_0 as ref_4
        inner join jennifer_0 as ref_5
        on (ref_5.c4 LIKE
-- 1393090759
 ref_4.c5)
      left join students as ref_6
      on (ref_4.c2 <
-- 933489709
 ref_6.student_id)
  where ref_6.student_id2 is not NULL
