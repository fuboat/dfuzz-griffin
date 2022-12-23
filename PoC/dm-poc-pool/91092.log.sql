WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c13 as c1, 
    case when EXISTS (
        select  
            subq_0.c7 as c0, 
            ref_1.student_id as c1, 
            subq_0.c0 as c2, 
            15 as c3, 
            ref_1.student_id as c4
          from 
            students as ref_1
              right join students as ref_2
              on (ref_2.student_id >
-- 928096382
 subq_0.c3)
          where ref_2.student_id <>
-- 335612604
 (select student_id from students)
              ) then subq_0.c11 else subq_0.c11 end
       as c2, 
    subq_0.c11 as c3, 
    subq_0.c7 as c4, 
    subq_0.c6 as c5
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          37 as c4, 
          ref_0.student_id2 as c5, 
          76 as c6, 
          case when 24 is not NULL then ref_0.student_id2 else ref_0.student_id2 end
             as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id2 as c11, 
          REPLICATE
-- 2100477583
(
            cast((select student_id from students)
               as DOUBLE),
            cast(ref_0.student_id as DOUBLE)) as c12, 
          ref_0.student_id as c13
        from 
          students as ref_0
        where ref_0.student_id MOD
-- 1270186431
 ref_0.student_id) as subq_0
  where subq_0.c3 >
-- 928096382
 subq_0.c3), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    (select student_id from students)
       as c5, 
    (select student_id from students)
       as c6
  from 
    (select  
          case when EXISTS (
              select  
                  ref_3.student_id as c0, 
                  ref_4.student_id as c1, 
                  ref_4.student_id as c2, 
                  ref_3.student_id2 as c3
                from 
                  students as ref_4
                where ref_4.student_id LIKE
-- 1647190800
 ref_4.student_id2) then ref_3.student_id else ref_3.student_id end
             as c0
        from 
          students as ref_3
        where ref_3.student_id2 LIKE
-- 1916928191
 cast(null as TEXT)) as subq_1
  where (((1=1)) 
      and (EXISTS (
        select  
            subq_1.c0 as c0, 
            (select student_id from students)
               as c1, 
            subq_1.c0 as c2, 
            ref_5.student_id2 as c3, 
            ref_6.student_id as c4, 
            subq_1.c0 as c5, 
            subq_1.c0 as c6, 
            ref_5.student_id as c7, 
            ref_6.student_id as c8, 
            subq_1.c0 as c9, 
            ref_6.student_id as c10, 
            subq_1.c0 as c11, 
            92 as c12, 
            21 as c13, 
            ref_5.student_id2 as c14
          from 
            students as ref_5
              left join students as ref_6
              on (ref_6.student_id2 LIKE
-- 680720613
 ref_5.student_id)
          where ref_6.student_id2 LIKE
-- 1916928191
 ref_5.student_id2))) 
    and (EXISTS (
      select  
          ref_7.student_id2 as c0, 
          ref_7.student_id2 as c1, 
          ref_7.student_id2 as c2, 
          subq_1.c0 as c3, 
          subq_1.c0 as c4, 
          ref_7.student_id as c5, 
          subq_1.c0 as c6
        from 
          students as ref_7
        where ref_7.student_id =
-- 965234660
 ref_7.student_id)))
select  
    subq_2.c2 as c0, 
    subq_2.c4 as c1, 
    subq_2.c5 as c2, 
    subq_2.c11 as c3, 
    subq_2.c2 as c4, 
    (select student_id2 from students)
       as c5
  from 
    (select  
          ref_12.student_id as c0, 
          ref_9.c2 as c1, 
          ref_12.student_id2 as c2, 
          ref_10.c0 as c3, 
          ref_10.c1 as c4, 
          ref_10.c2 as c5, 
          (select student_id2 from students)
             as c6, 
          ref_12.student_id as c7, 
          ref_9.c3 as c8, 
          ref_12.student_id as c9, 
          ref_9.c3 as c10, 
          ref_8.student_id as c11, 
          ref_12.student_id as c12, 
          ref_12.student_id as c13, 
          case when ref_12.student_id2 LIKE
-- 1916928191
 ref_10.c1 then ref_8.student_id else ref_8.student_id end
             as c14, 
          ref_10.c5 as c15, 
          ref_8.student_id as c16, 
          ref_8.student_id as c17, 
          ref_8.student_id as c18, 
          ref_9.c5 as c19, 
          ref_10.c1 as c20, 
          ref_9.c3 as c21
        from 
          students as ref_8
              right join jennifer_1 as ref_9
                inner join jennifer_1 as ref_10
                on (ref_10.c6 !=
-- 593441089
 ref_9.c0)
              on (EXISTS (
                  select  
                      ref_8.student_id2 as c0, 
                      ref_8.student_id2 as c1
                    from 
                      students as ref_11
                    where ref_10.c3 <=
-- 657129085
 cast(null as DOUBLE)))
            left join students as ref_12
            on (ref_10.c6 <>
-- 335612604
 ref_12.student_id)
        where ref_9.c0 is NULL) as subq_2
  where NULLIF
-- 1914711381
(
      cast((select student_id from students)
         as DOUBLE),
      cast(subq_2.c5 as DOUBLE)) !=
-- 593441089
 subq_2.c10
