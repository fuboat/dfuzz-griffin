WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_1.student_id2 as c1, 
                    ref_0.student_id2 as c2, 
                    ref_1.student_id2 as c3, 
                    ref_1.student_id as c4
                  from 
                    students as ref_1
                  where ref_1.student_id >
-- 928096382
 ref_0.student_id)) 
              or (((ref_0.student_id <
-- 1533193837
 ref_0.student_id) 
                  and ((1=1))) 
                or (EXISTS (
                  select  
                      ref_2.student_id as c0
                    from 
                      students as ref_2
                    where (((ref_2.student_id2 LIKE
-- 680720613
 ref_2.student_id) 
                          and ((1<>1))) 
                        and (((1=1)) 
                          or ((ref_0.student_id2 LIKE
-- 1916928191
 ref_0.student_id2) 
                            or ((ref_2.student_id >=
-- 335486058
 ref_2.student_id) 
                              and ((1=1)))))) 
                      or (ref_2.student_id !=
-- 593441089
 cast(null as DOUBLE))))) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where ref_0.student_id >=
-- 335486058
 ref_0.student_id) as subq_0
  where case when subq_0.c0 <>
-- 335612604
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       <>
-- 335612604
 subq_0.c0)
select  
    subq_1.c3 as c0, 
    case when subq_1.c1 <
-- 1533193837
 subq_1.c1 then subq_1.c1 else subq_1.c1 end
       as c1
  from 
    (select  
          ref_5.student_id2 as c0, 
          ref_3.c0 as c1, 
          ref_3.c1 as c2, 
          70 as c3, 
          ref_8.student_id as c4, 
          ref_8.student_id2 as c5, 
          ref_4.student_id2 as c6
        from 
          jennifer_0 as ref_3
              inner join students as ref_4
                left join students as ref_5
                on ((EXISTS (
                      select  
                          ref_5.student_id as c0, 
                          ref_5.student_id as c1, 
                          ref_4.student_id2 as c2, 
                          30 as c3, 
                          ref_6.student_id as c4, 
                          ref_6.student_id as c5, 
                          ref_5.student_id as c6, 
                          ref_5.student_id2 as c7, 
                          ref_4.student_id2 as c8, 
                          ref_5.student_id2 as c9
                        from 
                          students as ref_6
                        where ((cast(null as DOUBLE) <=
-- 657129085
 ref_4.student_id) 
                            and (ref_5.student_id >
-- 928096382
 ref_4.student_id)) 
                          and (EXISTS (
                            select  
                                ref_6.student_id2 as c0, 
                                ref_6.student_id2 as c1, 
                                ref_6.student_id as c2, 
                                (select student_id2 from students)
                                   as c3, 
                                ref_4.student_id as c4, 
                                ref_7.c0 as c5, 
                                ref_5.student_id2 as c6, 
                                ref_6.student_id as c7, 
                                ref_7.c0 as c8, 
                                ref_5.student_id as c9, 
                                ref_6.student_id2 as c10, 
                                ref_6.student_id2 as c11, 
                                ref_5.student_id as c12, 
                                ref_7.c0 as c13, 
                                (select student_id2 from students)
                                   as c14, 
                                ref_4.student_id2 as c15, 
                                ref_6.student_id2 as c16, 
                                ref_5.student_id as c17
                              from 
                                jennifer_0 as ref_7
                              where ref_5.student_id >
-- 928096382
 ref_7.c0)))) 
                    or ((ref_5.student_id <>
-- 335612604
 ref_4.student_id) 
                      or ((1<>1))))
              on ((1<>1))
            left join students as ref_8
            on (ref_5.student_id >=
-- 335486058
 ref_3.c1)
        where ref_3.c0 is not NULL) as subq_1
  where ((1=1)) 
    and (subq_1.c4 <
-- 1533193837
 LEAST
-- 581339349
(
        cast(subq_1.c2 as DOUBLE)))
