WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3
  from 
    (select  
          case when (((EXISTS (
                    select  
                        ref_1.student_id as c0, 
                        (select student_id2 from students)
                           as c1
                      from 
                        students as ref_1
                      where ref_1.student_id2 LIKE
-- 1916928191
 ref_1.student_id2)) 
                  or (ref_0.student_id >
-- 928096382
 ref_0.student_id)) 
                and (((1<>1)) 
                  or (ref_0.student_id !=
-- 593441089
 ref_0.student_id))) 
              or (ref_0.student_id <
-- 1533193837
 ref_0.student_id) then (select student_id from students)
               else (select student_id from students)
               end
             as c0
        from 
          students as ref_0
        where ref_0.student_id ==
-- 1931101489
 ref_0.student_id) as subq_0
  where (subq_0.c0 is NULL) 
    or (subq_0.c0 <
-- 1533193837
 subq_0.c0)), 

jennifer_1 AS (select  
    (select student_id from students)
       as c0, 
    subq_2.c1 as c1, 
    subq_2.c2 as c2, 
    subq_2.c0 as c3, 
    (select student_id from students)
       as c4, 
    subq_2.c1 as c5, 
    subq_2.c1 as c6
  from 
    (select  
          subq_1.c3 as c0, 
          subq_1.c2 as c1, 
          subq_1.c4 as c2
        from 
          (select  
                ref_2.student_id as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id2 as c4
              from 
                students as ref_2
              where ref_2.student_id MOD
-- 1270186431
 ref_2.student_id) as subq_1
        where (1<>1)) as subq_2
  where EXISTS (
    select  
        subq_3.c5 as c0, 
        LOG
-- 817922951
(
          cast((select student_id from students)
             as DOUBLE),
          cast(subq_2.c1 as DOUBLE)) as c1, 
        subq_2.c0 as c2, 
        case when (select student_id from students)
               =
-- 965234660
 subq_3.c4 then subq_2.c0 else subq_2.c0 end
           as c3
      from 
        (select  
              subq_2.c0 as c0, 
              subq_2.c0 as c1, 
              subq_2.c2 as c2, 
              ref_3.student_id2 as c3, 
              ref_3.student_id as c4, 
              ref_3.student_id2 as c5, 
              subq_2.c0 as c6, 
              subq_2.c1 as c7
            from 
              students as ref_3
            where EXISTS (
              select  
                  ref_3.student_id as c0, 
                  ref_3.student_id as c1, 
                  ref_4.student_id2 as c2, 
                  subq_2.c2 as c3
                from 
                  students as ref_4
                where (1<>1))) as subq_3
      where subq_3.c4 >
-- 928096382
 subq_2.c1))
select  
    ref_13.student_id2 as c0, 
    ref_10.c3 as c1
  from 
    jennifer_1 as ref_5
          inner join jennifer_0 as ref_6
          on (EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_7.student_id as c1, 
                  ref_6.c0 as c2
                from 
                  students as ref_7
                where ref_6.c2 >=
-- 335486058
 ref_5.c4))
        inner join jennifer_1 as ref_8
          inner join jennifer_1 as ref_9
          on (ref_8.c5 = ref_9.c0 )
        on (ref_8.c1 =
-- 965234660
 ref_6.c3)
      inner join jennifer_0 as ref_10
          right join students as ref_11
          on (EXISTS (
              select  
                  ref_10.c2 as c0, 
                  ref_10.c0 as c1, 
                  ref_10.c2 as c2
                from 
                  students as ref_12
                where 51 is not NULL))
        inner join students as ref_13
        on (ref_10.c3 >
-- 928096382
 ref_11.student_id)
      on (ref_5.c3 LIKE
-- 680720613
 ref_5.c1)
  where (1<>1)
