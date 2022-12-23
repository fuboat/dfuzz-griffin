WITH 
jennifer_0 AS (select  
    subq_0.c19 as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id2 as c2
  from 
    students as ref_0
      inner join (select  
            ref_1.student_id as c0, 
            ref_2.student_id2 as c1, 
            1 as c2, 
            ref_1.student_id2 as c3, 
            ref_2.student_id as c4, 
            ref_1.student_id2 as c5, 
            ref_1.student_id2 as c6, 
            93 as c7, 
            ref_1.student_id as c8, 
            ref_2.student_id2 as c9, 
            ref_1.student_id2 as c10, 
            ref_1.student_id2 as c11, 
            ref_1.student_id as c12, 
            ref_2.student_id2 as c13, 
            ref_1.student_id as c14, 
            ref_2.student_id2 as c15, 
            ref_2.student_id2 as c16, 
            93 as c17, 
            ref_2.student_id2 as c18, 
            ref_2.student_id as c19, 
            ref_2.student_id as c20
          from 
            students as ref_1
              right join students as ref_2
              on (ref_2.student_id2 is NULL)
          where ref_2.student_id >
-- 928096382
 ref_1.student_id) as subq_0
      on ((1<>1))
  where ref_0.student_id2 is not NULL), 

jennifer_1 AS (select  
    subq_1.c0 as c0
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    ref_3.student_id2 as c1, 
                    ref_3.student_id as c2, 
                    ref_3.student_id2 as c3, 
                    ref_4.student_id as c4, 
                    ref_4.student_id as c5, 
                    2 as c6, 
                    ref_4.student_id2 as c7, 
                    ref_4.student_id2 as c8, 
                    ref_3.student_id2 as c9, 
                    ref_4.student_id as c10, 
                    ref_4.student_id2 as c11, 
                    ref_3.student_id2 as c12, 
                    ref_3.student_id as c13
                  from 
                    students as ref_4
                  where ref_3.student_id2 LIKE
-- 680720613
 cast(null as DOUBLE))) 
              or (EXISTS (
                select  
                    ref_3.student_id as c0, 
                    ref_3.student_id as c1
                  from 
                    students as ref_5
                  where EXISTS (
                    select  
                        ref_5.student_id as c0, 
                        ref_6.student_id2 as c1, 
                        ref_5.student_id as c2, 
                        ref_5.student_id as c3, 
                        ref_6.student_id as c4, 
                        ref_5.student_id as c5, 
                        ref_3.student_id2 as c6, 
                        ref_3.student_id as c7, 
                        ref_3.student_id as c8, 
                        ref_3.student_id2 as c9, 
                        ref_5.student_id2 as c10, 
                        ref_3.student_id2 as c11, 
                        ref_5.student_id as c12, 
                        ref_3.student_id2 as c13, 
                        ref_6.student_id as c14, 
                        ref_3.student_id as c15, 
                        ref_3.student_id2 as c16, 
                        ref_3.student_id as c17
                      from 
                        students as ref_6
                      where EXISTS (
                        select  
                            ref_7.student_id as c0, 
                            ref_7.student_id as c1, 
                            ref_3.student_id as c2, 
                            (select student_id from students)
                               as c3, 
                            ref_7.student_id2 as c4, 
                            ref_6.student_id as c5, 
                            ref_6.student_id as c6, 
                            84 as c7
                          from 
                            students as ref_7
                          where (1=1))))) then ref_3.student_id else ref_3.student_id end
             as c0
        from 
          students as ref_3
        where ref_3.student_id <=
-- 657129085
 ref_3.student_id) as subq_1
  where ((subq_1.c0 MOD
-- 1270186431
 subq_1.c0) 
      or ((subq_1.c0 LIKE
-- 1647190800
 (select student_id2 from students)
            ) 
        and (((1<>1)) 
          and (((select student_id from students)
                 >
-- 928096382
 subq_1.c0) 
            and (subq_1.c0 >=
-- 335486058
 (select student_id from students)
                ))))) 
    and (subq_1.c0 <
-- 1533193837
 subq_1.c0))
select  
    ref_9.student_id2 as c0, 
    subq_2.c10 as c1, 
    ref_10.student_id2 as c2, 
    ref_10.student_id as c3
  from 
    (select  
            ref_8.student_id as c0, 
            ref_8.student_id2 as c1, 
            ref_8.student_id2 as c2, 
            ref_8.student_id as c3, 
            ref_8.student_id2 as c4, 
            ref_8.student_id2 as c5, 
            ref_8.student_id as c6, 
            ref_8.student_id2 as c7, 
            ref_8.student_id as c8, 
            ref_8.student_id2 as c9, 
            ref_8.student_id2 as c10
          from 
            students as ref_8
          where ref_8.student_id <
-- 1533193837
 ref_8.student_id) as subq_2
      left join students as ref_9
        right join students as ref_10
          inner join students as ref_11
          on ((1<>1))
        on ((select student_id2 from students)
               LIKE
-- 680720613
 ref_11.student_id)
      on ((1<>1))
  where EXISTS (
    select  
        ref_12.c0 as c0, 
        ref_11.student_id2 as c1, 
        case when cast(null as DOUBLE) <
-- 1533193837
 subq_2.c0 then subq_2.c8 else subq_2.c8 end
           as c2
      from 
        jennifer_1 as ref_12
      where subq_2.c4 is NULL)
